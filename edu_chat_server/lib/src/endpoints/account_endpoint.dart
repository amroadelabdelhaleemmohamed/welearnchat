import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide RateLimiter;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_context.dart';
import '../services/errors.dart';
import '../services/rate_limiter.dart';
import '../services/room_service.dart';

/// Self registration with an email address.
///
/// The account is created without an email verification code, because the
/// pilot has no SMTP provider. Students pick their class from the public
/// catalog; the server still validates that the chosen room exists and is a
/// class room. Passwords are handled by the Serverpod email identity provider,
/// so the app signs in through the regular `emailIdp.login` endpoint
/// afterwards.
class AccountEndpoint extends Endpoint {
  Future<AppUser?> me(Session session) async {
    if (session.authenticated == null) return null;
    return AuthContext.requireUser(session);
  }

  Future<AppUser> register(
    Session session,
    String email,
    String password,
    String fullName,
    UuidValue? classRoomId,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  ) async {
    final normalizedEmail = email.trim().toLowerCase();
    final cleanName = fullName.trim();

    if (!_isEmail(normalizedEmail)) {
      throw appError(ErrorCode.invalidEmail);
    }
    if (password.length < 8) {
      throw appError(ErrorCode.weakPassword);
    }
    if (cleanName.isEmpty) {
      throw appError(ErrorCode.invalidEmail, 'full name is required');
    }

    RateLimiter.check(
      'register:$normalizedEmail',
      maxHits: 5,
      window: const Duration(minutes: 10),
    );

    final alreadyRegistered = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );
    if (alreadyRegistered != null) {
      throw appError(ErrorCode.emailTaken);
    }

    // The first account of the deployment owns it, even if an earlier attempt
    // left an orphaned profile behind.
    final isFirstUser =
        await AppUser.db.count(
          session,
          where: (t) => t.role.equals(AppRole.admin),
        ) ==
        0;

    Room? room;
    if (!isFirstUser) {
      if (classRoomId == null) {
        throw appError(ErrorCode.classRequired);
      }
      room = await Room.db.findById(session, classRoomId);
      if (room == null || room.type != RoomType.classRoom) {
        throw appError(ErrorCode.classNotFound);
      }
    }

    // 1. Auth user.
    final authUser = await AuthServices.instance.authUsers.create(session);

    // 2. Email + password credentials.
    final emailIdp = AuthServices.getIdentityProvider<EmailIdp>();
    await emailIdp.admin.createEmailAuthentication(
      session,
      authUserId: authUser.id,
      email: normalizedEmail,
      password: password,
    );

    // 3. Profile. The very first account owns the deployment.
    final user = await AppUser.db.insertRow(
      session,
      AppUser(
        authUserId: authUser.id.toString(),
        email: normalizedEmail,
        fullName: cleanName,
        role: isFirstUser ? AppRole.admin : AppRole.student,
        isActive: true,
        instituteName: _clean(instituteName),
        departmentName: _clean(departmentName),
        regionName: _clean(regionName),
        phoneNumber: _clean(phoneNumber),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    // 4. Announcements membership for everyone.
    final announcements = await RoomService.ensureAnnouncementsRoom(session);
    await RoomService.ensureMembership(session, announcements, user);

    // 5. Class membership.
    if (room != null) {
      await RoomMember.db.insertRow(
        session,
        RoomMember(
          roomId: room.id!,
          userId: user.id!,
          role: AppRole.student,
          status: MemberStatus.active,
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    }

    await AuditService.log(
      session,
      actor: user,
      action: 'account.register',
      targetType: 'user',
      targetId: user.id!.toString(),
      details: isFirstUser ? 'first user -> admin' : 'joined ${room?.name}',
    );

    return user;
  }

  /// Lets the signed-in account complete or correct its personal details.
  Future<AppUser> updateProfile(
    Session session,
    String fullName,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  ) async {
    final user = await AuthContext.requireUser(session);
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) {
      throw appError(ErrorCode.invalidEmail, 'full name is required');
    }

    final updated = await AppUser.db.updateRow(
      session,
      user.copyWith(
        fullName: cleanName,
        instituteName: _clean(instituteName),
        departmentName: _clean(departmentName),
        regionName: _clean(regionName),
        phoneNumber: _clean(phoneNumber),
      ),
    );

    await AuditService.log(
      session,
      actor: updated,
      action: 'account.update_profile',
      targetType: 'user',
      targetId: updated.id!.toString(),
    );
    return updated;
  }

  /// Development helper: promotes an existing account. Only works while no
  /// admin exists, so it cannot be abused after setup.
  Future<AppResponse> claimAdmin(Session session) async {
    final user = await AuthContext.requireUser(session);
    final admins = await AppUser.db.count(
      session,
      where: (t) => t.role.equals(AppRole.admin),
    );
    if (admins > 0) {
      throw appError(ErrorCode.wrongState, 'an admin already exists');
    }

    final updated = await AppUser.db.updateRow(
      session,
      user.copyWith(role: AppRole.admin),
    );
    await AuditService.log(
      session,
      actor: updated,
      action: 'account.claim_admin',
      targetType: 'user',
      targetId: updated.id!.toString(),
    );
    return AppResponse(ok: true, text: 'promoted to admin');
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  static bool _isEmail(String value) {
    final at = value.indexOf('@');
    if (at <= 0) return false;
    final domain = value.substring(at + 1);
    return domain.contains('.') && !domain.endsWith('.');
  }
}
