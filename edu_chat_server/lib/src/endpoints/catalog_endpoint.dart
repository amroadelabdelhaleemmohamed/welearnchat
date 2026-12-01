import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Public read-only catalog used by the sign-up screen and by students who
/// need to join a class. It deliberately exposes only the class name and id —
/// never the join code or any account information.
class CatalogEndpoint extends Endpoint {
  Future<AppCatalog> load(Session session) async {
    final rooms = await Room.db.find(
      session,
      where: (t) => t.type.equals(RoomType.classRoom),
      orderBy: (t) => t.name,
    );

    final adminCount = await AppUser.db.count(
      session,
      where: (t) => t.role.equals(AppRole.admin),
    );

    return AppCatalog(
      classes: [
        for (final room in rooms)
          ClassOption(
            id: room.id!,
            name: room.name,
            gradeLevel: room.gradeLevel,
            academicYear: room.academicYear,
          ),
      ],
      needsAdmin: adminCount == 0,
    );
  }
}
