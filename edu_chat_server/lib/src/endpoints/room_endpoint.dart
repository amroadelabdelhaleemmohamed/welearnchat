import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_context.dart';
import '../services/authorization.dart';
import '../services/errors.dart';
import '../services/rate_limiter.dart';
import '../services/room_service.dart';

class RoomEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Every room the signed-in user can open: the announcements room plus the
  /// class room (or rooms) they belong to.
  Future<List<RoomView>> myRooms(Session session) async {
    final user = await AuthContext.requireUser(session);
    final announcements = await RoomService.ensureAnnouncementsRoom(session);
    await RoomService.ensureMembership(session, announcements, user);

    final memberships = await RoomMember.db.find(
      session,
      where: (t) =>
          t.userId.equals(user.id!) &
          (t.status.equals(MemberStatus.active) |
              t.status.equals(MemberStatus.frozen)),
    );

    final views = <RoomView>[];
    for (final member in memberships) {
      final room = await Room.db.findById(session, member.roomId);
      if (room == null) continue;
      views.add(await _view(session, room, member));
    }

    // Supervisors and admins can open every class room, even rooms created
    // before their account existed. The membership object is transient.
    if (Authorization.isSupervisor(user)) {
      final allRooms = await Room.db.find(
        session,
        where: (t) => t.type.equals(RoomType.classRoom),
      );
      final alreadyAdded = views.map((view) => view.room.id).toSet();
      for (final room in allRooms) {
        if (alreadyAdded.contains(room.id)) continue;
        final member = await AuthContext.requireRoomAccess(
          session,
          room.id!,
          user,
        );
        views.add(await _view(session, room, member));
      }
    }
    return views;
  }

  /// Joining a class by selecting it from the public class list.
  Future<RoomView> joinByClass(Session session, UuidValue roomId) async {
    final user = await AuthContext.requireUser(session);
    final room = await Room.db.findById(session, roomId);
    if (room == null || room.type != RoomType.classRoom) {
      throw appError(ErrorCode.classNotFound);
    }
    return _joinRoom(session, user, room);
  }

  /// Legacy code based join, kept for rooms created before the class list.
  Future<RoomView> joinByCode(Session session, String code) async {
    final user = await AuthContext.requireUser(session);

    RateLimiterGuard.checkJoinCode(user);

    final room = await Room.db.findFirstRow(
      session,
      where: (t) =>
          t.joinCode.equals(code.trim()) & t.type.equals(RoomType.classRoom),
    );
    if (room == null) {
      throw appError(ErrorCode.invalidJoinCode);
    }
    return _joinRoom(session, user, room);
  }

  Future<RoomView> _joinRoom(Session session, AppUser user, Room room) async {
    var member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.userId.equals(user.id!),
    );

    if (member == null) {
      member = await RoomMember.db.insertRow(
        session,
        RoomMember(
          roomId: room.id!,
          userId: user.id!,
          role: AppRole.student,
          status: MemberStatus.active,
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    } else if (member.status == MemberStatus.removed) {
      member = await RoomMember.db.updateRow(
        session,
        member.copyWith(
          status: MemberStatus.active,
          removedAt: null,
          removedBy: null,
        ),
      );
    }

    await AuditService.log(
      session,
      actor: user,
      action: 'room.join',
      roomId: room.id,
      targetType: 'user',
      targetId: user.id!.toString(),
    );

    return _view(session, room, member);
  }

  /// Rotating the code invalidates the old one immediately.
  Future<Room> rotateJoinCode(Session session, UuidValue roomId) async {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(session, roomId, user);
    Authorization.requireModeratorOfRoom(user, member);

    final room = await Room.db.findById(session, roomId);
    if (room == null) throw appError(ErrorCode.notFound);

    final code = await _uniqueCode(session);
    final updated = await Room.db.updateRow(
      session,
      room.copyWith(
        joinCode: code,
        joinCodeRotatedAt: DateTime.now().toUtc(),
      ),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.rotate_code',
      roomId: roomId,
    );
    return updated;
  }

  /// Names and counts for the room roster. Any room member may read it, but it
  /// deliberately omits contact details and emails.
  Future<List<MemberView>> roster(Session session, UuidValue roomId) async {
    final user = await AuthContext.requireUser(session);
    await AuthContext.requireRoomAccess(session, roomId, user);

    final rows = await RoomMember.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );

    final result = <MemberView>[];
    for (final row in rows) {
      if (row.status == MemberStatus.removed) continue;
      final profile = await AppUser.db.findById(session, row.userId);
      if (profile == null) continue;
      result.add(
        MemberView(
          member: row,
          fullName: profile.fullName,
          email: '',
        ),
      );
    }
    return result;
  }

  /// Adds an existing registered account to the room. The global role of the
  /// account decides the room role: teachers can only add students, supervisors
  /// can add students and teachers, and admins can add anyone.
  Future<MemberView> addMember(
    Session session,
    UuidValue roomId,
    String email,
  ) async {
    final user = await AuthContext.requireUser(session);
    final actorMember = await AuthContext.requireRoomAccess(
      session,
      roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final target = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email.trim().toLowerCase()),
    );
    if (target == null) throw appError(ErrorCode.notFound, 'no such account');
    if (!target.isActive) {
      throw appError(ErrorCode.accountDisabled);
    }
    Authorization.requireCanActOn(user, target);

    var member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(target.id!),
    );
    if (member != null && member.status != MemberStatus.removed) {
      throw appError(ErrorCode.wrongState, 'already a member of this room');
    }

    if (member == null) {
      member = await RoomMember.db.insertRow(
        session,
        RoomMember(
          roomId: roomId,
          userId: target.id!,
          role: target.role,
          status: MemberStatus.active,
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    } else {
      member = await RoomMember.db.updateRow(
        session,
        member.copyWith(
          role: target.role,
          status: MemberStatus.active,
          removedAt: null,
          removedBy: null,
          frozenUntil: null,
        ),
      );
    }

    await RoomService.broadcastUser(
      session,
      target.id!,
      ChatEvent(
        kind: ChatEventKind.memberStatusChanged,
        text: 'تمت إضافتك إلى غرفة الصف',
        memberStatus: MemberStatus.active,
      ),
    );
    await RoomService.broadcastModeration(
      session,
      roomId,
      ChatEvent(
        kind: ChatEventKind.systemNotice,
        text: 'تمت إضافة ${target.fullName} إلى الغرفة',
      ),
    );
    await AuditService.log(
      session,
      actor: user,
      action: 'room.add_member',
      roomId: roomId,
      targetType: 'user',
      targetId: target.id!.toString(),
      details: target.role.name,
    );
    return _memberView(member, target);
  }

  /// Staff search across the room. Contact fields are included, but each role
  /// only sees the accounts it is allowed to manage.
  Future<List<MemberView>> searchMembers(
    Session session,
    UuidValue roomId,
    String query,
  ) async {
    final user = await AuthContext.requireUser(session);
    final actorMember = await AuthContext.requireRoomAccess(
      session,
      roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final term = query.trim().toLowerCase();
    if (term.isEmpty) return [];

    final rows = await RoomMember.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );

    final result = <MemberView>[];
    for (final row in rows) {
      if (!Authorization.canSearchRole(user, row.role)) continue;
      final profile = await AppUser.db.findById(session, row.userId);
      if (profile == null) continue;

      final haystack = [
        profile.fullName,
        profile.email,
        profile.phoneNumber,
        profile.instituteName,
        profile.departmentName,
        profile.regionName,
        row.subjectName,
      ].whereType<String>().join(' ').toLowerCase();
      if (haystack.contains(term)) result.add(_memberView(row, profile));
    }
    return result;
  }

  Future<List<MemberView>> members(Session session, UuidValue roomId) async {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(session, roomId, user);
    Authorization.requireModeratorOfRoom(user, member);

    final rows = await RoomMember.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );

    final result = <MemberView>[];
    for (final row in rows) {
      final profile = await AppUser.db.findById(session, row.userId);
      if (profile == null) continue;
      result.add(_memberView(row, profile));
    }
    return result;
  }

  MemberView _memberView(RoomMember member, AppUser profile) {
    return MemberView(
      member: member,
      fullName: profile.fullName,
      email: profile.email,
      phoneNumber: profile.phoneNumber,
      instituteName: profile.instituteName,
      departmentName: profile.departmentName,
      regionName: profile.regionName,
    );
  }

  Future<RoomView> _view(
    Session session,
    Room room,
    RoomMember member,
  ) async {
    final lastRead = member.lastReadAt;
    final unread = lastRead == null
        ? await ChatMessage.db.count(
            session,
            where: (t) =>
                t.roomId.equals(room.id!) &
                t.status.equals(MessageStatus.visible),
          )
        : await ChatMessage.db.count(
            session,
            where: (t) =>
                t.roomId.equals(room.id!) &
                t.status.equals(MessageStatus.visible) &
                (t.createdAt > lastRead),
          );

    final pending =
        Authorization.isModerator(
          await AuthContext.requireUser(session),
        )
        ? await RoomService.pendingCount(session, room.id!)
        : 0;

    return RoomView(
      room: room,
      member: member,
      unreadCount: unread,
      pendingCount: pending,
      isChatEnabled: await RoomService.acceptsMessages(session, room),
    );
  }

  Future<String> _uniqueCode(Session session) async {
    for (var i = 0; i < 10; i++) {
      final code = RoomService.generateJoinCode();
      final clash = await Room.db.findFirstRow(
        session,
        where: (t) => t.joinCode.equals(code),
      );
      if (clash == null) return code;
    }
    throw appError(ErrorCode.wrongState, 'could not allocate a join code');
  }
}

/// Small guard so a student cannot brute force join codes.
abstract final class RateLimiterGuard {
  static void checkJoinCode(AppUser user) {
    RateLimiter.check(
      'join:${user.id}',
      maxHits: 5,
      window: const Duration(minutes: 10),
    );
  }
}
