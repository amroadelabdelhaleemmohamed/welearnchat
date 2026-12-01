import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Append-only log of every administrative action.
///
/// There is intentionally no update or delete endpoint for this table.
abstract final class AuditService {
  static Future<void> log(
    Session session, {
    required AppUser actor,
    required String action,
    UuidValue? roomId,
    String? targetType,
    String? targetId,
    String? details,
  }) async {
    await ModerationAudit.db.insertRow(
      session,
      ModerationAudit(
        actorId: actor.id!,
        actorName: actor.fullName,
        roomId: roomId,
        action: action,
        targetType: targetType,
        targetId: targetId,
        details: details,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
