import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_context.dart';
import '../services/authorization.dart';
import '../services/errors.dart';
import '../services/rate_limiter.dart';
import '../services/room_service.dart';

class MessageEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const maxLength = 1000;

  Future<ChatMessage> send(
    Session session,
    UuidValue roomId,
    String content,
  ) async {
    final user = await AuthContext.requireUser(session);
    final room = await Room.db.findById(session, roomId);
    if (room == null) throw appError(ErrorCode.notFound);

    final member = await AuthContext.requireMembership(session, roomId, user);
    final isAnnouncements = room.type == RoomType.announcements;

    if (isAnnouncements) {
      // Only supervisors and admins may post announcements.
      if (!Authorization.isSupervisor(user)) {
        throw appError(ErrorCode.announcementsOnly);
      }
    } else {
      if (member.status == MemberStatus.frozen) {
        if (AuthContext.isFrozen(member)) {
          throw appError(ErrorCode.memberFrozen);
        }
        // Freeze expired: reactivate lazily, no scheduled job needed.
        await RoomMember.db.updateRow(
          session,
          member.copyWith(status: MemberStatus.active, frozenUntil: null),
        );
      }
      if (!await RoomService.acceptsMessages(session, room)) {
        throw appError(ErrorCode.chatClosed);
      }
    }

    final text = content.trim();
    if (text.isEmpty) throw appError(ErrorCode.emptyMessage);
    if (text.length > maxLength) throw appError(ErrorCode.messageTooLong);

    RateLimiter.check(
      'send:${user.id}',
      maxHits: 60,
      window: const Duration(hours: 1),
    );
    RateLimiter.check(
      'send-fast:${user.id}',
      maxHits: 1,
      window: const Duration(seconds: 2),
    );
    RateLimiter.checkDuplicate(
      'send-dup:${user.id}',
      text,
      const Duration(seconds: 30),
    );

    final isStaff = Authorization.isModerator(user);
    final needsApproval =
        !isAnnouncements &&
        !isStaff &&
        room.studentMessagePolicy == StudentMessagePolicy.preApproval;

    final message = await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        roomId: roomId,
        senderId: user.id!,
        senderName: user.fullName,
        senderRole: user.role,
        subjectName: member.role == AppRole.teacher ? member.subjectName : null,
        content: text,
        status: needsApproval ? MessageStatus.pending : MessageStatus.visible,
        type: MessageType.text,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final count = await RoomService.pendingCount(session, roomId);

    if (needsApproval) {
      // By default pending messages stay in the moderation queue. When a
      // teacher has allowed this student for today, the message also reaches
      // the room channel immediately.
      await RoomService.broadcastModeration(
        session,
        roomId,
        ChatEvent(
          kind: ChatEventKind.pendingNew,
          message: message,
          count: count,
        ),
      );
      if (await RoomService.isStudentVisibleToday(
        session,
        roomId,
        user.id!,
      )) {
        await RoomService.broadcast(
          session,
          roomId,
          ChatEvent(kind: ChatEventKind.messageNew, message: message),
        );
      }
    } else {
      await RoomService.broadcast(
        session,
        roomId,
        ChatEvent(kind: ChatEventKind.messageNew, message: message),
      );
      if (count > 0) {
        await RoomService.broadcastModeration(
          session,
          roomId,
          ChatEvent(kind: ChatEventKind.queueCountChanged, count: count),
        );
      }
    }

    return message;
  }

  Future<List<ChatMessage>> history(
    Session session,
    UuidValue roomId,
    DateTime? before,
    int limit,
  ) async {
    final user = await AuthContext.requireUser(session);
    await AuthContext.requireRoomAccess(session, roomId, user);

    final isModerator = Authorization.isModerator(user);
    final allowedStudents = isModerator
        ? const <UuidValue>{}
        : await RoomService.studentsVisibleToday(session, roomId);

    final take = limit.clamp(1, 50);
    final cutoff = before?.toUtc();

    final rows = await ChatMessage.db.find(
      session,
      where: (t) {
        Expression condition;
        if (isModerator) {
          // Teachers, supervisors and admins see every message in the room,
          // including messages still waiting for approval or already hidden.
          condition =
              t.status.equals(MessageStatus.visible) |
              t.status.equals(MessageStatus.pending) |
              t.status.equals(MessageStatus.hidden);
        } else {
          condition =
              t.status.equals(MessageStatus.visible) |
              (t.status.equals(MessageStatus.pending) &
                  t.senderId.equals(user.id!));
          for (final studentId in allowedStudents) {
            condition =
                condition |
                (t.status.equals(MessageStatus.pending) &
                    t.senderId.equals(studentId));
          }
        }
        var filter = t.roomId.equals(roomId) & condition;
        if (cutoff != null) {
          filter = filter & (t.createdAt < cutoff);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: take,
    );

    if (isModerator || allowedStudents.isEmpty) return rows;

    // A daily permission never unlocks older pending messages.
    final today = RoomService.dayKey();
    return rows.where((message) {
      if (message.status != MessageStatus.pending ||
          message.senderId == user.id) {
        return true;
      }
      if (!allowedStudents.contains(message.senderId)) return false;
      return RoomService.dayKey(message.createdAt) == today;
    }).toList();
  }

  Future<AppResponse> markRead(
    Session session,
    UuidValue roomId,
    DateTime? readAt,
  ) async {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(
      session,
      roomId,
      user,
      allowRemoved: true,
    );
    // Supervisors may read rooms without a persisted membership row.
    if (member.id == null) return AppResponse(ok: true);

    await RoomMember.db.updateRow(
      session,
      member.copyWith(lastReadAt: readAt?.toUtc() ?? DateTime.now().toUtc()),
    );
    return AppResponse(ok: true);
  }

  Future<AppResponse> deleteOwn(Session session, UuidValue messageId) async {
    final user = await AuthContext.requireUser(session);
    final message = await ChatMessage.db.findById(session, messageId);
    if (message == null) throw appError(ErrorCode.notFound);

    final isOwner = message.senderId == user.id;
    if (!isOwner) {
      final member = await AuthContext.requireMembership(
        session,
        message.roomId,
        user,
      );
      Authorization.requireModeratorOfRoom(user, member);
    }

    await ChatMessage.db.updateRow(
      session,
      message.copyWith(
        status: MessageStatus.deleted,
        deletedAt: DateTime.now().toUtc(),
        content: '',
      ),
    );

    await RoomService.broadcast(
      session,
      message.roomId,
      ChatEvent(
        kind: ChatEventKind.messageRemoved,
        message: message.copyWith(status: MessageStatus.deleted),
      ),
    );
    return AppResponse(ok: true);
  }
}
