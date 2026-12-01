import '../generated/protocol.dart';
import 'errors.dart';

/// Role rules for rooms. Kept next to the endpoints so the same logic is
/// reused by messaging, moderation and administration.
abstract final class Authorization {
  static bool isAdmin(AppUser user) => user.role == AppRole.admin;

  static bool isSupervisor(AppUser user) =>
      user.role == AppRole.supervisor || isAdmin(user);

  /// Teacher, supervisor or admin - i.e. may review messages.
  static bool isModerator(AppUser user) =>
      user.role == AppRole.teacher || isSupervisor(user);

  static void requireAdmin(AppUser user) {
    if (!isAdmin(user)) throw appError(ErrorCode.notAdmin);
  }

  static void requireSupervisor(AppUser user) {
    if (!isSupervisor(user)) throw appError(ErrorCode.notModerator);
  }

  static void requireModerator(AppUser user) {
    if (!isModerator(user)) throw appError(ErrorCode.notModerator);
  }

  /// Teachers may only act on the rooms they are assigned to; supervisors and
  /// admins act on every room.
  static void requireModeratorOfRoom(AppUser user, RoomMember member) {
    if (isSupervisor(user)) return;
    if (user.role == AppRole.teacher && member.role == AppRole.teacher) return;
    throw appError(ErrorCode.notModerator);
  }

  /// A teacher cannot moderate a supervisor or an admin.
  static void requireCanActOn(AppUser actor, AppUser target) {
    requireModerator(actor);
    if (isAdmin(actor)) return;
    if (actor.role == AppRole.supervisor) {
      // A supervisor manages teachers and students, not peer supervisors.
      if (target.role != AppRole.student && target.role != AppRole.teacher) {
        throw appError(ErrorCode.notModerator);
      }
      return;
    }
    // Teacher: students only.
    if (target.role != AppRole.student) {
      throw appError(ErrorCode.notModerator);
    }
  }

  /// Roles an actor may find when searching room members. Teachers only see
  /// students, supervisors see teachers and students, admins see everyone.
  static bool canSearchRole(AppUser actor, AppRole target) {
    if (isAdmin(actor)) return true;
    if (actor.role == AppRole.supervisor) {
      return target == AppRole.student || target == AppRole.teacher;
    }
    if (actor.role == AppRole.teacher) return target == AppRole.student;
    return false;
  }
}
