import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_context.dart';
import '../services/authorization.dart';

/// Live channels for the app.
///
/// * `room_<id>`       everyone in the room: new and approved messages.
/// * `moderation_<id>` teachers and supervisors: the pending queue.
/// * `user_<id>`       the member themself: freeze / removal notices.
class StreamEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Stream<ChatEvent> watchRoom(Session session, UuidValue roomId) async* {
    final user = await AuthContext.requireUser(session);
    await AuthContext.requireRoomAccess(session, roomId, user);
    yield* session.messages.createStream<ChatEvent>('room_$roomId');
  }

  Stream<ChatEvent> watchModeration(
    Session session,
    UuidValue roomId,
  ) async* {
    final user = await AuthContext.requireUser(session);
    final member = await AuthContext.requireRoomAccess(session, roomId, user);
    Authorization.requireModeratorOfRoom(user, member);
    yield* session.messages.createStream<ChatEvent>('moderation_$roomId');
  }

  Stream<ChatEvent> watchMe(Session session) async* {
    final user = await AuthContext.requireUser(session);
    yield* session.messages.createStream<ChatEvent>('user_${user.id}');
  }
}
