import '../generated/protocol.dart';

/// Central place for the error codes the Flutter app switches on.
abstract final class ErrorCode {
  static const unauthorized = 'unauthorized';
  static const profileMissing = 'profile_missing';
  static const accountDisabled = 'account_disabled';
  static const notMember = 'not_member';
  static const notModerator = 'not_moderator';
  static const notAdmin = 'not_admin';
  static const memberFrozen = 'member_frozen';
  static const memberRemoved = 'member_removed';
  static const chatClosed = 'chat_closed';
  static const roomClosed = 'room_closed';
  static const announcementsOnly = 'announcements_only';
  static const invalidJoinCode = 'invalid_join_code';
  static const classRequired = 'class_required';
  static const classNotFound = 'class_not_found';
  static const emailTaken = 'email_taken';
  static const weakPassword = 'weak_password';
  static const invalidEmail = 'invalid_email';
  static const emptyMessage = 'empty_message';
  static const messageTooLong = 'message_too_long';
  static const rateLimited = 'rate_limited';
  static const notFound = 'not_found';
  static const confirmationMismatch = 'confirmation_mismatch';
  static const wrongState = 'wrong_state';
  static const lastAdmin = 'last_admin';
}

AppException appError(String code, [String? details]) =>
    AppException(code: code, details: details);
