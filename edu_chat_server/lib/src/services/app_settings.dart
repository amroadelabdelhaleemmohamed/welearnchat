import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Global switches stored in the database so they survive restarts.
abstract final class AppSettings {
  static const chatEnabledKey = 'chat_enabled';
  static const schoolIdKey = 'school_id';

  /// The single school of the pilot deployment.
  static final UuidValue schoolId = UuidValue.fromString(
    '11111111-1111-4111-8111-111111111111',
  );

  static Future<String?> read(Session session, String key) async {
    final row = await AppSetting.db.findFirstRow(
      session,
      where: (t) => t.key.equals(key),
    );
    return row?.value;
  }

  static Future<void> write(
    Session session,
    String key,
    String value,
    AppUser actor,
  ) async {
    final existing = await AppSetting.db.findFirstRow(
      session,
      where: (t) => t.key.equals(key),
    );
    if (existing == null) {
      await AppSetting.db.insertRow(
        session,
        AppSetting(
          key: key,
          value: value,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    } else {
      await AppSetting.db.updateRow(
        session,
        existing.copyWith(value: value, updatedAt: DateTime.now().toUtc()),
      );
    }
  }

  /// The master switch owned by the admin. Defaults to open.
  static Future<bool> chatEnabled(Session session) async {
    final value = await read(session, chatEnabledKey);
    return value != 'false';
  }
}
