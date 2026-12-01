import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_context.dart';
import '../services/authorization.dart';
import '../services/errors.dart';
import '../services/room_service.dart';

/// Teacher / supervisor tools for a single room.
class ModerationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Freezes always last 24 hours, and the duration is decided by the server.
  static const freezeDuration = Duration(hours: 24);

  Future<List<ChatMessage>> pending(
    Session session,
    UuidValue roomId,
  ) async {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(session, roomId, user);
    Authorization.requireModeratorOfRoom(user, member);

    return ChatMessage.db.find(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.status.equals(MessageStatus.pending),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Ids of students whose messages may be shown today. The list empties by
  /// itself the next morning because only today's day key is stored.
  Future<List<UuidValue>> allowedStudentsToday(
    Session session,
    UuidValue roomId,
  ) async {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(session, roomId, user);
    Authorization.requireModeratorOfRoom(user, member);
    return (await RoomService.studentsVisibleToday(session, roomId)).toList();
  }

  /// Grants or removes the temporary daily permission for one student. The
  /// message status is not changed: the messages become visible now and are
  /// hidden again automatically at midnight.
  Future<RoomMember> setStudentMessagesVisible(
    Session session,
    UuidValue roomId,
    UuidValue studentId,
    bool visible,
  ) async {
    final user = await AuthContext.requireUser(session);
    final actorMember = await AuthContext.requireRoomAccess(
      session,
      roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final target = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(studentId),
    );
    if (target == null) {
      throw appError(ErrorCode.notFound, 'no such member');
    }

    final targetUser = await AppUser.db.findById(session, studentId);
    if (targetUser == null) {
      throw appError(ErrorCode.notFound, 'no such account');
    }
    Authorization.requireCanActOn(user, targetUser);
    if (target.role != AppRole.student) {
      throw appError(
        ErrorCode.wrongState,
        'only student messages need permission',
      );
    }

    final day = RoomService.dayKey();
    final updated = await RoomMember.db.updateRow(
      session,
      target.copyWith(studentMessagesVisibleOn: visible ? day : null),
    );

    // Push today's pending messages to (or remove them from) the room channel
    // so the change appears without a page refresh.
    final todayMessages = await ChatMessage.db.find(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.senderId.equals(studentId) &
          t.status.equals(MessageStatus.pending),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    for (final message in todayMessages.where(
      (item) => RoomService.dayKey(item.createdAt) == day,
    )) {
      await RoomService.broadcast(
        session,
        roomId,
        ChatEvent(
          kind: visible
              ? ChatEventKind.messageNew
              : ChatEventKind.messageRemoved,
          message: message,
        ),
      );
    }

    await AuditService.log(
      session,
      actor: user,
      action: visible
          ? 'student_messages.allow_today'
          : 'student_messages.revoke_today',
      roomId: roomId,
      targetType: 'user',
      targetId: studentId.toString(),
      details: day,
    );
    return updated;
  }

  Future<ChatMessage> approve(Session session, UuidValue messageId) async {
    final user = await AuthContext.requireUser(session);
    final message = await ChatMessage.db.findById(session, messageId);
    if (message == null) throw appError(ErrorCode.notFound);

    final member = await AuthContext.requireRoomAccess(
      session,
      message.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, member);
    if (message.status != MessageStatus.pending) {
      throw appError(ErrorCode.wrongState);
    }

    final updated = await ChatMessage.db.updateRow(
      session,
      message.copyWith(
        status: MessageStatus.visible,
        moderatedBy: user.id,
        moderatedAt: DateTime.now().toUtc(),
      ),
    );

    await RoomService.broadcast(
      session,
      message.roomId,
      ChatEvent(kind: ChatEventKind.messageApproved, message: updated),
    );
    final count = await RoomService.pendingCount(session, message.roomId);
    await RoomService.broadcastModeration(
      session,
      message.roomId,
      ChatEvent(kind: ChatEventKind.queueCountChanged, count: count),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'message.approve',
      roomId: message.roomId,
      targetType: 'message',
      targetId: messageId.toString(),
    );
    return updated;
  }

  Future<ChatMessage> hide(
    Session session,
    UuidValue messageId,
    String? reason,
  ) async {
    final user = await AuthContext.requireUser(session);
    final message = await ChatMessage.db.findById(session, messageId);
    if (message == null) throw appError(ErrorCode.notFound);

    final member = await AuthContext.requireRoomAccess(
      session,
      message.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, member);
    if (message.status == MessageStatus.deleted) {
      throw appError(ErrorCode.wrongState);
    }

    final updated = await ChatMessage.db.updateRow(
      session,
      message.copyWith(
        status: MessageStatus.hidden,
        moderatedBy: user.id,
        moderatedAt: DateTime.now().toUtc(),
        hiddenReason: reason,
      ),
    );

    // Remove it from student screens, even if it was already visible.
    await RoomService.broadcast(
      session,
      message.roomId,
      ChatEvent(kind: ChatEventKind.messageRemoved, message: updated),
    );
    final count = await RoomService.pendingCount(session, message.roomId);
    await RoomService.broadcastModeration(
      session,
      message.roomId,
      ChatEvent(kind: ChatEventKind.queueCountChanged, count: count),
    );

    await AuditService.log(
      session,
      actor: user,
      action: 'message.hide',
      roomId: message.roomId,
      targetType: 'message',
      targetId: messageId.toString(),
      details: reason,
    );
    return updated;
  }

  /// Freeze a student for 24 hours. Read access stays, writing is blocked.
  Future<RoomMember> freeze(Session session, UuidValue memberId) async {
    final user = await AuthContext.requireUser(session);
    final target = await RoomMember.db.findById(session, memberId);
    if (target == null) throw appError(ErrorCode.notFound);

    final actorMember = await AuthContext.requireRoomAccess(
      session,
      target.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final targetUser = await AppUser.db.findById(session, target.userId);
    if (targetUser == null) throw appError(ErrorCode.notFound);
    Authorization.requireCanActOn(user, targetUser);

    if (target.status == MemberStatus.removed) {
      throw appError(ErrorCode.wrongState, 'member was removed');
    }

    final now = DateTime.now().toUtc();
    final updated = await RoomMember.db.updateRow(
      session,
      target.copyWith(
        status: MemberStatus.frozen,
        frozenUntil: now.add(freezeDuration),
      ),
    );

    await _pushStatus(session, updated, targetUser, 'تم تجميدك لمدة 24 ساعة');
    await AuditService.log(
      session,
      actor: user,
      action: 'member.freeze',
      roomId: target.roomId,
      targetType: 'user',
      targetId: targetUser.id!.toString(),
      details: 'until ${updated.frozenUntil?.toIso8601String()}',
    );
    return updated;
  }

  Future<RoomMember> unfreeze(Session session, UuidValue memberId) async {
    final user = await AuthContext.requireUser(session);
    final target = await RoomMember.db.findById(session, memberId);
    if (target == null) throw appError(ErrorCode.notFound);

    final actorMember = await AuthContext.requireRoomAccess(
      session,
      target.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final targetUser = await AppUser.db.findById(session, target.userId);
    if (targetUser == null) throw appError(ErrorCode.notFound);
    Authorization.requireCanActOn(user, targetUser);

    final updated = await RoomMember.db.updateRow(
      session,
      target.copyWith(status: MemberStatus.active, frozenUntil: null),
    );

    await _pushStatus(session, updated, targetUser, 'تم رفع التجميد عنك');
    await AuditService.log(
      session,
      actor: user,
      action: 'member.unfreeze',
      roomId: target.roomId,
      targetType: 'user',
      targetId: targetUser.id!.toString(),
    );
    return updated;
  }

  /// Removing a member blocks reading and writing in that room.
  Future<RoomMember> remove(Session session, UuidValue memberId) async {
    final user = await AuthContext.requireUser(session);
    final target = await RoomMember.db.findById(session, memberId);
    if (target == null) throw appError(ErrorCode.notFound);

    final actorMember = await AuthContext.requireRoomAccess(
      session,
      target.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final targetUser = await AppUser.db.findById(session, target.userId);
    if (targetUser == null) throw appError(ErrorCode.notFound);
    Authorization.requireCanActOn(user, targetUser);

    final updated = await RoomMember.db.updateRow(
      session,
      target.copyWith(
        status: MemberStatus.removed,
        removedAt: DateTime.now().toUtc(),
        removedBy: user.id,
        frozenUntil: null,
      ),
    );

    await _pushStatus(session, updated, targetUser, 'تم إخراجك من غرفة الصف');
    await AuditService.log(
      session,
      actor: user,
      action: 'member.remove',
      roomId: target.roomId,
      targetType: 'user',
      targetId: targetUser.id!.toString(),
    );
    return updated;
  }

  Future<RoomMember> restore(Session session, UuidValue memberId) async {
    final user = await AuthContext.requireUser(session);
    final target = await RoomMember.db.findById(session, memberId);
    if (target == null) throw appError(ErrorCode.notFound);

    final actorMember = await AuthContext.requireRoomAccess(
      session,
      target.roomId,
      user,
    );
    Authorization.requireModeratorOfRoom(user, actorMember);

    final targetUser = await AppUser.db.findById(session, target.userId);
    if (targetUser == null) throw appError(ErrorCode.notFound);
    Authorization.requireCanActOn(user, targetUser);

    final updated = await RoomMember.db.updateRow(
      session,
      target.copyWith(
        status: MemberStatus.active,
        removedAt: null,
        removedBy: null,
      ),
    );

    await _pushStatus(session, updated, targetUser, 'تمت إعادتك إلى غرفة الصف');
    await AuditService.log(
      session,
      actor: user,
      action: 'member.restore',
      roomId: target.roomId,
      targetType: 'user',
      targetId: targetUser.id!.toString(),
    );
    return updated;
  }

  Future<void> _pushStatus(
    Session session,
    RoomMember updated,
    AppUser targetUser,
    String text,
  ) async {
    await RoomService.broadcastUser(
      session,
      targetUser.id!,
      ChatEvent(
        kind: ChatEventKind.memberStatusChanged,
        text: text,
        memberStatus: updated.status,
        frozenUntil: updated.frozenUntil,
      ),
    );
    await RoomService.broadcastModeration(
      session,
      updated.roomId,
      ChatEvent(kind: ChatEventKind.systemNotice, text: text),
    );
  }
}
