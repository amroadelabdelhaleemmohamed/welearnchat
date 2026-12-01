import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'app_settings.dart';

/// Room level helpers shared by the endpoints.
abstract final class RoomService {
  static const announcementsName = 'إعلانات المدرسة';

  static String get academicYear {
    final now = DateTime.now();
    // School year starts in September.
    final start = now.month >= 9 ? now.year : now.year - 1;
    return '$start/${start + 1}';
  }

  /// Local school day key used by the temporary "show this student's messages
  /// today" permission. It is compared with the same key on every request, so
  /// the permission expires at midnight without any scheduled job.
  static String dayKey([DateTime? now]) {
    final date = (now ?? DateTime.now()).toLocal();
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static Future<bool> isStudentVisibleToday(
    Session session,
    UuidValue roomId,
    UuidValue studentId,
  ) async {
    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.userId.equals(studentId) &
          t.studentMessagesVisibleOn.equals(dayKey()),
    );
    return member != null;
  }

  /// Student ids whose pending messages may be shown in the room today.
  static Future<Set<UuidValue>> studentsVisibleToday(
    Session session,
    UuidValue roomId,
  ) async {
    final rows = await RoomMember.db.find(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.studentMessagesVisibleOn.equals(dayKey()),
    );
    return rows.map((row) => row.userId).toSet();
  }

  static String generateJoinCode([Random? random]) {
    final rnd = random ?? Random.secure();
    final value = List.generate(6, (_) => rnd.nextInt(10)).join();
    return value;
  }

  /// The announcements room is created on demand, once per deployment.
  static Future<Room> ensureAnnouncementsRoom(Session session) async {
    final existing = await Room.db.findFirstRow(
      session,
      where: (t) => t.type.equals(RoomType.announcements),
    );
    if (existing != null) return existing;

    return Room.db.insertRow(
      session,
      Room(
        schoolId: AppSettings.schoolId,
        type: RoomType.announcements,
        name: announcementsName,
        academicYear: academicYear,
        isOpen: true,
        studentMessagePolicy: StudentMessagePolicy.preApproval,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Everyone who signs in can read the announcements room.
  static Future<RoomMember> ensureMembership(
    Session session,
    Room room,
    AppUser user,
  ) async {
    final existing = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.userId.equals(user.id!),
    );
    if (existing != null) return existing;

    return RoomMember.db.insertRow(
      session,
      RoomMember(
        roomId: room.id!,
        userId: user.id!,
        role: user.role,
        status: MemberStatus.active,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
  }

  static Future<bool> chatEnabled(Session session) =>
      AppSettings.chatEnabled(session);

  /// A class room accepts messages when the admin switch and the room switch
  /// are both open. Announcements only depend on the room itself.
  static Future<bool> acceptsMessages(Session session, Room room) async {
    if (!room.isOpen) return false;
    if (room.type == RoomType.announcements) return true;
    return chatEnabled(session);
  }

  static Future<int> pendingCount(Session session, UuidValue roomId) async {
    return ChatMessage.db.count(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.status.equals(MessageStatus.pending),
    );
  }

  static Future<void> broadcast(
    Session session,
    UuidValue roomId,
    ChatEvent event,
  ) async {
    await session.messages.postMessage('room_$roomId', event);
  }

  static Future<void> broadcastModeration(
    Session session,
    UuidValue roomId,
    ChatEvent event,
  ) async {
    await session.messages.postMessage('moderation_$roomId', event);
  }

  static Future<void> broadcastUser(
    Session session,
    UuidValue userId,
    ChatEvent event,
  ) async {
    await session.messages.postMessage('user_$userId', event);
  }

  /// Writes a system line inside the room and pushes it to everyone.
  static Future<void> systemNotice(
    Session session,
    Room room, {
    required AppUser actor,
    required String text,
    bool visibleToStudents = true,
  }) async {
    final message = await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        roomId: room.id!,
        senderId: actor.id!,
        senderName: actor.fullName,
        senderRole: actor.role,
        content: text,
        status: MessageStatus.visible,
        type: MessageType.system,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    if (visibleToStudents) {
      await broadcast(
        session,
        room.id!,
        ChatEvent(
          kind: ChatEventKind.systemNotice,
          message: message,
          text: text,
        ),
      );
    }
  }
}
