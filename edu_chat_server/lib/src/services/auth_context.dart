import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'authorization.dart';
import 'errors.dart';

/// Resolves the signed-in [AppUser] and the membership of a room.
///
/// Everything that touches user data goes through here so that the
/// authentication rules live in one place instead of being repeated in
/// every endpoint.
abstract final class AuthContext {
  /// Returns the [AppUser] linked to the current session.
  static Future<AppUser> requireUser(Session session) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw appError(ErrorCode.unauthorized);
    }

    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.userIdentifier),
    );

    if (user == null) {
      throw appError(ErrorCode.profileMissing);
    }
    if (!user.isActive) {
      throw appError(ErrorCode.accountDisabled);
    }
    return user;
  }

  /// Returns the membership row of [user] in [roomId], or throws.
  static Future<RoomMember> requireMembership(
    Session session,
    UuidValue roomId,
    AppUser user, {
    bool allowRemoved = false,
  }) async {
    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(user.id!),
    );

    if (member == null) {
      throw appError(ErrorCode.notMember);
    }
    if (!allowRemoved && member.status == MemberStatus.removed) {
      throw appError(ErrorCode.memberRemoved);
    }
    return member;
  }

  /// Room access for reading and moderation. Supervisors and admins may open
  /// every room even when they were never added as a member; they receive a
  /// transient membership object for that case (it is never persisted).
  static Future<RoomMember> requireRoomAccess(
    Session session,
    UuidValue roomId,
    AppUser user, {
    bool allowRemoved = false,
  }) async {
    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(user.id!),
    );

    if (member != null) {
      if (!allowRemoved &&
          member.status == MemberStatus.removed &&
          !Authorization.isSupervisor(user)) {
        throw appError(ErrorCode.memberRemoved);
      }
      return member;
    }

    if (Authorization.isSupervisor(user)) {
      return RoomMember(
        roomId: roomId,
        userId: user.id!,
        role: user.role,
        status: MemberStatus.active,
        joinedAt: DateTime.now().toUtc(),
      );
    }

    throw appError(ErrorCode.notMember);
  }

  /// True when the member is frozen and the freeze has not expired yet.
  ///
  /// Expiry is evaluated lazily here, so no scheduled job is needed.
  static bool isFrozen(RoomMember member, {DateTime? now}) {
    if (member.status != MemberStatus.frozen) return false;
    final until = member.frozenUntil;
    if (until == null) return true;
    return until.isAfter(now ?? DateTime.now().toUtc());
  }
}
