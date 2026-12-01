/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:edu_chat_client/src/protocol/app_catalog.dart' as _i77vjxhv;
import 'package:edu_chat_client/src/protocol/app_response.dart' as _iojn6ul3;
import 'package:edu_chat_client/src/protocol/app_role.dart' as _ibh3e9cw;
import 'package:edu_chat_client/src/protocol/app_user.dart' as _imhgtbuc;
import 'package:edu_chat_client/src/protocol/chat_event.dart' as _ibf7hrw7;
import 'package:edu_chat_client/src/protocol/chat_message.dart' as _ijm9r7lj;
import 'package:edu_chat_client/src/protocol/member_view.dart' as _i64xvbyx;
import 'package:edu_chat_client/src/protocol/moderation_audit.dart'
    as _ip41fww3;
import 'package:edu_chat_client/src/protocol/room.dart' as _iun0uy36;
import 'package:edu_chat_client/src/protocol/room_member.dart' as _izn4kfc4;
import 'package:edu_chat_client/src/protocol/room_view.dart' as _ik9tk059;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Self registration with an email address.
///
/// The account is created without an email verification code, because the
/// pilot has no SMTP provider. Students pick their class from the public
/// catalog; the server still validates that the chosen room exists and is a
/// class room. Passwords are handled by the Serverpod email identity provider,
/// so the app signs in through the regular `emailIdp.login` endpoint
/// afterwards.
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  _ida.Future<_imhgtbuc.AppUser?> me() =>
      caller.callServerEndpoint<_imhgtbuc.AppUser?>(
        'account',
        'me',
        {},
      );

  _ida.Future<_imhgtbuc.AppUser> register(
    String email,
    String password,
    String fullName,
    _isc.UuidValue? classRoomId,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  ) => caller.callServerEndpoint<_imhgtbuc.AppUser>(
    'account',
    'register',
    {
      'email': email,
      'password': password,
      'fullName': fullName,
      'classRoomId': classRoomId,
      'instituteName': instituteName,
      'departmentName': departmentName,
      'regionName': regionName,
      'phoneNumber': phoneNumber,
    },
  );

  /// Lets the signed-in account complete or correct its personal details.
  _ida.Future<_imhgtbuc.AppUser> updateProfile(
    String fullName,
    String? instituteName,
    String? departmentName,
    String? regionName,
    String? phoneNumber,
  ) => caller.callServerEndpoint<_imhgtbuc.AppUser>(
    'account',
    'updateProfile',
    {
      'fullName': fullName,
      'instituteName': instituteName,
      'departmentName': departmentName,
      'regionName': regionName,
      'phoneNumber': phoneNumber,
    },
  );

  /// Development helper: promotes an existing account. Only works while no
  /// admin exists, so it cannot be abused after setup.
  _ida.Future<_iojn6ul3.AppResponse> claimAdmin() =>
      caller.callServerEndpoint<_iojn6ul3.AppResponse>(
        'account',
        'claimAdmin',
        {},
      );
}

/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Master switch. Only the admin owns it.
  _ida.Future<bool> setGlobalChatEnabled(bool enabled) =>
      caller.callServerEndpoint<bool>(
        'admin',
        'setGlobalChatEnabled',
        {'enabled': enabled},
      );

  _ida.Future<bool> globalChatEnabled() => caller.callServerEndpoint<bool>(
    'admin',
    'globalChatEnabled',
    {},
  );

  /// Opening and closing a single room belongs to supervisors and admins.
  _ida.Future<_iun0uy36.Room> setRoomOpen(
    _isc.UuidValue roomId,
    bool isOpen,
  ) => caller.callServerEndpoint<_iun0uy36.Room>(
    'admin',
    'setRoomOpen',
    {
      'roomId': roomId,
      'isOpen': isOpen,
    },
  );

  /// Supervisors create the class rooms; the name is the class name.
  _ida.Future<_iun0uy36.Room> createRoom(
    String name,
    String? gradeLevel,
    String? contactPhone,
  ) => caller.callServerEndpoint<_iun0uy36.Room>(
    'admin',
    'createRoom',
    {
      'name': name,
      'gradeLevel': gradeLevel,
      'contactPhone': contactPhone,
    },
  );

  /// Assigns an existing account as the room teacher. [subjectName] is stored
  /// on the membership so it can be shown beside the teacher's name in chat.
  _ida.Future<_izn4kfc4.RoomMember> assignTeacher(
    _isc.UuidValue roomId,
    String email,
    String? subjectName,
  ) => caller.callServerEndpoint<_izn4kfc4.RoomMember>(
    'admin',
    'assignTeacher',
    {
      'roomId': roomId,
      'email': email,
      'subjectName': subjectName,
    },
  );

  /// Lets an administrator correct the subject shown beside a teacher's name.
  _ida.Future<_izn4kfc4.RoomMember> setTeacherSubject(
    _isc.UuidValue roomId,
    _isc.UuidValue userId,
    String? subjectName,
  ) => caller.callServerEndpoint<_izn4kfc4.RoomMember>(
    'admin',
    'setTeacherSubject',
    {
      'roomId': roomId,
      'userId': userId,
      'subjectName': subjectName,
    },
  );

  /// Adds a supervisor to one class room. A plain account is promoted first,
  /// so the room membership and the global role stay in sync.
  _ida.Future<_izn4kfc4.RoomMember> assignSupervisor(
    _isc.UuidValue roomId,
    String email,
  ) => caller.callServerEndpoint<_izn4kfc4.RoomMember>(
    'admin',
    'assignSupervisor',
    {
      'roomId': roomId,
      'email': email,
    },
  );

  /// Every class room in the school, for the administration screens.
  _ida.Future<List<_iun0uy36.Room>> rooms() =>
      caller.callServerEndpoint<List<_iun0uy36.Room>>(
        'admin',
        'rooms',
        {},
      );

  /// Accounts, so an admin can promote a teacher or a supervisor.
  _ida.Future<List<_imhgtbuc.AppUser>> users() =>
      caller.callServerEndpoint<List<_imhgtbuc.AppUser>>(
        'admin',
        'users',
        {},
      );

  /// Only the admin changes global roles.
  _ida.Future<_imhgtbuc.AppUser> setUserRole(
    String email,
    _ibh3e9cw.AppRole role,
  ) => caller.callServerEndpoint<_imhgtbuc.AppUser>(
    'admin',
    'setUserRole',
    {
      'email': email,
      'role': role,
    },
  );

  /// Hard delete of every message in a class room. No archive by design.
  _ida.Future<_iojn6ul3.AppResponse> clearRoomMessages(
    _isc.UuidValue roomId,
    String confirmation,
  ) => caller.callServerEndpoint<_iojn6ul3.AppResponse>(
    'admin',
    'clearRoomMessages',
    {
      'roomId': roomId,
      'confirmation': confirmation,
    },
  );

  _ida.Future<List<_ip41fww3.ModerationAudit>> auditLog(
    _isc.UuidValue? roomId,
    int limit,
  ) => caller.callServerEndpoint<List<_ip41fww3.ModerationAudit>>(
    'admin',
    'auditLog',
    {
      'roomId': roomId,
      'limit': limit,
    },
  );
}

/// Public read-only catalog used by the sign-up screen and by students who
/// need to join a class. It deliberately exposes only the class name and id —
/// never the join code or any account information.
/// {@category Endpoint}
class EndpointCatalog extends _isc.EndpointRef {
  EndpointCatalog(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'catalog';

  _ida.Future<_i77vjxhv.AppCatalog> load() =>
      caller.callServerEndpoint<_i77vjxhv.AppCatalog>(
        'catalog',
        'load',
        {},
      );
}

/// {@category Endpoint}
class EndpointMessage extends _isc.EndpointRef {
  EndpointMessage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'message';

  _ida.Future<_ijm9r7lj.ChatMessage> send(
    _isc.UuidValue roomId,
    String content,
  ) => caller.callServerEndpoint<_ijm9r7lj.ChatMessage>(
    'message',
    'send',
    {
      'roomId': roomId,
      'content': content,
    },
  );

  _ida.Future<List<_ijm9r7lj.ChatMessage>> history(
    _isc.UuidValue roomId,
    DateTime? before,
    int limit,
  ) => caller.callServerEndpoint<List<_ijm9r7lj.ChatMessage>>(
    'message',
    'history',
    {
      'roomId': roomId,
      'before': before,
      'limit': limit,
    },
  );

  _ida.Future<_iojn6ul3.AppResponse> markRead(
    _isc.UuidValue roomId,
    DateTime? readAt,
  ) => caller.callServerEndpoint<_iojn6ul3.AppResponse>(
    'message',
    'markRead',
    {
      'roomId': roomId,
      'readAt': readAt,
    },
  );

  _ida.Future<_iojn6ul3.AppResponse> deleteOwn(_isc.UuidValue messageId) =>
      caller.callServerEndpoint<_iojn6ul3.AppResponse>(
        'message',
        'deleteOwn',
        {'messageId': messageId},
      );
}

/// Teacher / supervisor tools for a single room.
/// {@category Endpoint}
class EndpointModeration extends _isc.EndpointRef {
  EndpointModeration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'moderation';

  _ida.Future<List<_ijm9r7lj.ChatMessage>> pending(_isc.UuidValue roomId) =>
      caller.callServerEndpoint<List<_ijm9r7lj.ChatMessage>>(
        'moderation',
        'pending',
        {'roomId': roomId},
      );

  /// Ids of students whose messages may be shown today. The list empties by
  /// itself the next morning because only today's day key is stored.
  _ida.Future<List<_isc.UuidValue>> allowedStudentsToday(
    _isc.UuidValue roomId,
  ) => caller.callServerEndpoint<List<_isc.UuidValue>>(
    'moderation',
    'allowedStudentsToday',
    {'roomId': roomId},
  );

  /// Grants or removes the temporary daily permission for one student. The
  /// message status is not changed: the messages become visible now and are
  /// hidden again automatically at midnight.
  _ida.Future<_izn4kfc4.RoomMember> setStudentMessagesVisible(
    _isc.UuidValue roomId,
    _isc.UuidValue studentId,
    bool visible,
  ) => caller.callServerEndpoint<_izn4kfc4.RoomMember>(
    'moderation',
    'setStudentMessagesVisible',
    {
      'roomId': roomId,
      'studentId': studentId,
      'visible': visible,
    },
  );

  _ida.Future<_ijm9r7lj.ChatMessage> approve(_isc.UuidValue messageId) =>
      caller.callServerEndpoint<_ijm9r7lj.ChatMessage>(
        'moderation',
        'approve',
        {'messageId': messageId},
      );

  _ida.Future<_ijm9r7lj.ChatMessage> hide(
    _isc.UuidValue messageId,
    String? reason,
  ) => caller.callServerEndpoint<_ijm9r7lj.ChatMessage>(
    'moderation',
    'hide',
    {
      'messageId': messageId,
      'reason': reason,
    },
  );

  /// Freeze a student for 24 hours. Read access stays, writing is blocked.
  _ida.Future<_izn4kfc4.RoomMember> freeze(_isc.UuidValue memberId) =>
      caller.callServerEndpoint<_izn4kfc4.RoomMember>(
        'moderation',
        'freeze',
        {'memberId': memberId},
      );

  _ida.Future<_izn4kfc4.RoomMember> unfreeze(_isc.UuidValue memberId) =>
      caller.callServerEndpoint<_izn4kfc4.RoomMember>(
        'moderation',
        'unfreeze',
        {'memberId': memberId},
      );

  /// Removing a member blocks reading and writing in that room.
  _ida.Future<_izn4kfc4.RoomMember> remove(_isc.UuidValue memberId) =>
      caller.callServerEndpoint<_izn4kfc4.RoomMember>(
        'moderation',
        'remove',
        {'memberId': memberId},
      );

  _ida.Future<_izn4kfc4.RoomMember> restore(_isc.UuidValue memberId) =>
      caller.callServerEndpoint<_izn4kfc4.RoomMember>(
        'moderation',
        'restore',
        {'memberId': memberId},
      );
}

/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Every room the signed-in user can open: the announcements room plus the
  /// class room (or rooms) they belong to.
  _ida.Future<List<_ik9tk059.RoomView>> myRooms() =>
      caller.callServerEndpoint<List<_ik9tk059.RoomView>>(
        'room',
        'myRooms',
        {},
      );

  /// Joining a class by selecting it from the public class list.
  _ida.Future<_ik9tk059.RoomView> joinByClass(_isc.UuidValue roomId) =>
      caller.callServerEndpoint<_ik9tk059.RoomView>(
        'room',
        'joinByClass',
        {'roomId': roomId},
      );

  /// Legacy code based join, kept for rooms created before the class list.
  _ida.Future<_ik9tk059.RoomView> joinByCode(String code) =>
      caller.callServerEndpoint<_ik9tk059.RoomView>(
        'room',
        'joinByCode',
        {'code': code},
      );

  /// Rotating the code invalidates the old one immediately.
  _ida.Future<_iun0uy36.Room> rotateJoinCode(_isc.UuidValue roomId) =>
      caller.callServerEndpoint<_iun0uy36.Room>(
        'room',
        'rotateJoinCode',
        {'roomId': roomId},
      );

  /// Names and counts for the room roster. Any room member may read it, but it
  /// deliberately omits contact details and emails.
  _ida.Future<List<_i64xvbyx.MemberView>> roster(_isc.UuidValue roomId) =>
      caller.callServerEndpoint<List<_i64xvbyx.MemberView>>(
        'room',
        'roster',
        {'roomId': roomId},
      );

  /// Adds an existing registered account to the room. The global role of the
  /// account decides the room role: teachers can only add students, supervisors
  /// can add students and teachers, and admins can add anyone.
  _ida.Future<_i64xvbyx.MemberView> addMember(
    _isc.UuidValue roomId,
    String email,
  ) => caller.callServerEndpoint<_i64xvbyx.MemberView>(
    'room',
    'addMember',
    {
      'roomId': roomId,
      'email': email,
    },
  );

  /// Staff search across the room. Contact fields are included, but each role
  /// only sees the accounts it is allowed to manage.
  _ida.Future<List<_i64xvbyx.MemberView>> searchMembers(
    _isc.UuidValue roomId,
    String query,
  ) => caller.callServerEndpoint<List<_i64xvbyx.MemberView>>(
    'room',
    'searchMembers',
    {
      'roomId': roomId,
      'query': query,
    },
  );

  _ida.Future<List<_i64xvbyx.MemberView>> members(_isc.UuidValue roomId) =>
      caller.callServerEndpoint<List<_i64xvbyx.MemberView>>(
        'room',
        'members',
        {'roomId': roomId},
      );
}

/// Live channels for the app.
///
/// * `room_<id>`       everyone in the room: new and approved messages.
/// * `moderation_<id>` teachers and supervisors: the pending queue.
/// * `user_<id>`       the member themself: freeze / removal notices.
/// {@category Endpoint}
class EndpointStream extends _isc.EndpointRef {
  EndpointStream(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'stream';

  _ida.Stream<_ibf7hrw7.ChatEvent> watchRoom(_isc.UuidValue roomId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ibf7hrw7.ChatEvent>,
        _ibf7hrw7.ChatEvent
      >(
        'stream',
        'watchRoom',
        {'roomId': roomId},
        {},
      );

  _ida.Stream<_ibf7hrw7.ChatEvent> watchModeration(_isc.UuidValue roomId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ibf7hrw7.ChatEvent>,
        _ibf7hrw7.ChatEvent
      >(
        'stream',
        'watchModeration',
        {'roomId': roomId},
        {},
      );

  _ida.Stream<_ibf7hrw7.ChatEvent> watchMe() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ibf7hrw7.ChatEvent>,
        _ibf7hrw7.ChatEvent
      >(
        'stream',
        'watchMe',
        {},
        {},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    account = EndpointAccount(this);
    admin = EndpointAdmin(this);
    catalog = EndpointCatalog(this);
    message = EndpointMessage(this);
    moderation = EndpointModeration(this);
    room = EndpointRoom(this);
    stream = EndpointStream(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointAccount account;

  late final EndpointAdmin admin;

  late final EndpointCatalog catalog;

  late final EndpointMessage message;

  late final EndpointModeration moderation;

  late final EndpointRoom room;

  late final EndpointStream stream;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'account': account,
    'admin': admin,
    'catalog': catalog,
    'message': message,
    'moderation': moderation,
    'room': room,
    'stream': stream,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
