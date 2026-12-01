import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/app_settings.dart';
import '../services/audit_service.dart';
import '../services/auth_context.dart';
import '../services/authorization.dart';
import '../services/errors.dart';
import '../services/rate_limiter.dart';
import '../services/room_service.dart';

class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Master switch. Only the admin owns it.
  Future<bool> setGlobalChatEnabled(Session session, bool enabled) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireAdmin(user);

    await AppSettings.write(
      session,
      AppSettings.chatEnabledKey,
      enabled.toString(),
      user,
    );

    final rooms = await Room.db.find(
      session,
      where: (t) => t.type.equals(RoomType.classRoom),
    );
    for (final room in rooms) {
      await RoomService.broadcast(
        session,
        room.id!,
        ChatEvent(
          kind: ChatEventKind.availabilityChanged,
          isOpen: enabled && room.isOpen,
          text: enabled ? 'تم فتح الدردشة' : 'تم إغلاق الدردشة من الإدارة',
        ),
      );
    }

    await AuditService.log(
      session,
      actor: user,
      action: 'admin.global_chat',
      details: enabled.toString(),
    );
    return enabled;
  }

  Future<bool> globalChatEnabled(Session session) async {
    await AuthContext.requireUser(session);
    return AppSettings.chatEnabled(session);
  }

  /// Opening and closing a single room belongs to supervisors and admins.
  Future<Room> setRoomOpen(
    Session session,
    UuidValue roomId,
    bool isOpen,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    final room = await Room.db.findById(session, roomId);
    if (room == null) throw appError(ErrorCode.notFound);

    final updated = await Room.db.updateRow(
      session,
      room.copyWith(isOpen: isOpen),
    );

    await RoomService.broadcast(
      session,
      roomId,
      ChatEvent(
        kind: ChatEventKind.availabilityChanged,
        isOpen: isOpen && await RoomService.chatEnabled(session),
        text: isOpen ? 'تم فتح الغرفة' : 'تم إغلاق الغرفة',
      ),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.set_open',
      roomId: roomId,
      details: isOpen.toString(),
    );
    return updated;
  }

  /// Supervisors create the class rooms; the name is the class name.
  Future<Room> createRoom(
    Session session,
    String name,
    String? gradeLevel,
    String? contactPhone,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    final cleanName = name.trim();
    if (cleanName.isEmpty) throw appError(ErrorCode.notFound, 'name required');

    final code = await _uniqueCode(session);
    final room = await Room.db.insertRow(
      session,
      Room(
        schoolId: AppSettings.schoolId,
        type: RoomType.classRoom,
        name: cleanName,
        gradeLevel: gradeLevel,
        academicYear: RoomService.academicYear,
        isOpen: true,
        studentMessagePolicy: StudentMessagePolicy.preApproval,
        joinCode: code,
        joinCodeRotatedAt: DateTime.now().toUtc(),
        contactPhone: _clean(contactPhone),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    // The supervisor can already moderate it.
    await RoomMember.db.insertRow(
      session,
      RoomMember(
        roomId: room.id!,
        userId: user.id!,
        role: user.role,
        status: MemberStatus.active,
        joinedAt: DateTime.now().toUtc(),
      ),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.create',
      roomId: room.id,
      details: cleanName,
    );
    return room;
  }

  /// Assigns an existing account as the room teacher. [subjectName] is stored
  /// on the membership so it can be shown beside the teacher's name in chat.
  Future<RoomMember> assignTeacher(
    Session session,
    UuidValue roomId,
    String email,
    String? subjectName,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    var teacher = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email.trim().toLowerCase()),
    );
    if (teacher == null) throw appError(ErrorCode.notFound, 'no such account');

    final subject = subjectName?.trim();
    final cleanSubject = subject == null || subject.isEmpty
        ? null
        : (subject.length > 80 ? subject.substring(0, 80) : subject);

    // Assigning a room also gives the account the teacher role, otherwise the
    // room level permission would not match the global role checks.
    if (teacher.role == AppRole.student) {
      teacher = await AppUser.db.updateRow(
        session,
        teacher.copyWith(role: AppRole.teacher),
      );
    }

    final teacherId = teacher.id!;
    final existing = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(teacherId),
    );

    final member = existing == null
        ? await RoomMember.db.insertRow(
            session,
            RoomMember(
              roomId: roomId,
              userId: teacherId,
              role: AppRole.teacher,
              subjectName: cleanSubject,
              status: MemberStatus.active,
              joinedAt: DateTime.now().toUtc(),
            ),
          )
        : await RoomMember.db.updateRow(
            session,
            existing.copyWith(
              role: AppRole.teacher,
              subjectName: cleanSubject,
              status: MemberStatus.active,
              removedAt: null,
            ),
          );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.assign_teacher',
      roomId: roomId,
      targetType: 'user',
      targetId: teacher.id!.toString(),
      details: cleanSubject,
    );
    return member;
  }

  /// Lets an administrator correct the subject shown beside a teacher's name.
  Future<RoomMember> setTeacherSubject(
    Session session,
    UuidValue roomId,
    UuidValue userId,
    String? subjectName,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(userId),
    );
    if (member == null || member.role != AppRole.teacher) {
      throw appError(ErrorCode.wrongState, 'not a teacher in this room');
    }

    final subject = subjectName?.trim();
    final cleanSubject = subject == null || subject.isEmpty
        ? null
        : (subject.length > 80 ? subject.substring(0, 80) : subject);
    final updated = await RoomMember.db.updateRow(
      session,
      member.copyWith(subjectName: cleanSubject),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.teacher_subject',
      roomId: roomId,
      targetType: 'user',
      targetId: userId.toString(),
      details: cleanSubject,
    );
    return updated;
  }

  /// Adds a supervisor to one class room. A plain account is promoted first,
  /// so the room membership and the global role stay in sync.
  Future<RoomMember> assignSupervisor(
    Session session,
    UuidValue roomId,
    String email,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    var supervisor = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email.trim().toLowerCase()),
    );
    if (supervisor == null) {
      throw appError(ErrorCode.notFound, 'no such account');
    }

    if (supervisor.role == AppRole.student ||
        supervisor.role == AppRole.teacher) {
      supervisor = await AppUser.db.updateRow(
        session,
        supervisor.copyWith(role: AppRole.supervisor),
      );
    }

    final supervisorId = supervisor.id!;
    final existing = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(supervisorId),
    );

    final member = existing == null
        ? await RoomMember.db.insertRow(
            session,
            RoomMember(
              roomId: roomId,
              userId: supervisorId,
              role: AppRole.supervisor,
              status: MemberStatus.active,
              joinedAt: DateTime.now().toUtc(),
            ),
          )
        : await RoomMember.db.updateRow(
            session,
            existing.copyWith(
              role: AppRole.supervisor,
              status: MemberStatus.active,
              removedAt: null,
            ),
          );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.assign_supervisor',
      roomId: roomId,
      targetType: 'user',
      targetId: supervisor.id!.toString(),
    );
    return member;
  }

  /// Every class room in the school, for the administration screens.
  Future<List<Room>> rooms(Session session) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    return Room.db.find(
      session,
      where: (t) => t.type.equals(RoomType.classRoom),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Accounts, so an admin can promote a teacher or a supervisor.
  Future<List<AppUser>> users(Session session) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    return AppUser.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 500,
    );
  }

  /// Only the admin changes global roles.
  Future<AppUser> setUserRole(
    Session session,
    String email,
    AppRole role,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireAdmin(user);

    final target = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email.trim().toLowerCase()),
    );
    if (target == null) throw appError(ErrorCode.notFound, 'no such account');

    if (target.role == AppRole.admin && role != AppRole.admin) {
      final admins = await AppUser.db.count(
        session,
        where: (t) => t.role.equals(AppRole.admin),
      );
      if (admins <= 1) throw appError(ErrorCode.lastAdmin);
    }

    final updated = await AppUser.db.updateRow(
      session,
      target.copyWith(role: role),
    );

    // Keep the room memberships consistent with the new global role.
    if (role != AppRole.teacher && role != AppRole.supervisor) {
      final memberships = await RoomMember.db.find(
        session,
        where: (t) =>
            t.userId.equals(target.id!) & t.role.equals(AppRole.teacher),
      );
      for (final membership in memberships) {
        await RoomMember.db.updateRow(
          session,
          membership.copyWith(role: AppRole.student),
        );
      }
    }

    await AuditService.log(
      session,
      actor: user,
      action: 'admin.set_role',
      targetType: 'user',
      targetId: target.id!.toString(),
      details: '${target.role.name} -> ${role.name}',
    );
    return updated;
  }

  /// Hard delete of every message in a class room. No archive by design.
  Future<AppResponse> clearRoomMessages(
    Session session,
    UuidValue roomId,
    String confirmation,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    final room = await Room.db.findById(session, roomId);
    if (room == null) throw appError(ErrorCode.notFound);
    if (room.type == RoomType.announcements) {
      throw appError(ErrorCode.wrongState, 'announcements are not cleared');
    }
    if (confirmation.trim() != room.name.trim()) {
      throw appError(ErrorCode.confirmationMismatch);
    }

    RateLimiter.check(
      'clear:$roomId',
      maxHits: 1,
      window: const Duration(minutes: 10),
    );

    final count = await ChatMessage.db.count(
      session,
      where: (t) => t.roomId.equals(roomId),
    );

    await ChatMessage.db.deleteWhere(
      session,
      where: (t) => t.roomId.equals(roomId),
    );

    final members = await RoomMember.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
    );
    for (final member in members) {
      await RoomMember.db.updateRow(
        session,
        member.copyWith(lastReadAt: null, lastReadMessageId: null),
      );
    }

    await RoomService.broadcast(
      session,
      roomId,
      ChatEvent(
        kind: ChatEventKind.roomCleared,
        text: 'تم حذف جميع رسائل الغرفة',
        count: count,
      ),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'room.clear_messages',
      roomId: roomId,
      details: 'deleted=$count',
    );

    return AppResponse(ok: true, count: count, text: 'deleted $count messages');
  }

  Future<List<ModerationAudit>> auditLog(
    Session session,
    UuidValue? roomId,
    int limit,
  ) async {
    final user = await AuthContext.requireUser(session);
    Authorization.requireSupervisor(user);

    final take = limit.clamp(1, 200);
    if (roomId == null) {
      return ModerationAudit.db.find(
        session,
        orderBy: (t) => t.createdAt.desc(),
        limit: take,
      );
    }
    return ModerationAudit.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
      limit: take,
    );
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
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
