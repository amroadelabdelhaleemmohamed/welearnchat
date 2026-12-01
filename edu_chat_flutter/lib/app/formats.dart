import 'package:edu_chat_client/edu_chat_client.dart';

String twoDigits(int value) => value.toString().padLeft(2, '0');

/// Time of day in the Arabic 12 hour style, e.g. `٣:٤٥ م`.
String formatTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  final hour24 = local.hour;
  final hour = hour24 % 12 == 0 ? 12 : hour24 % 12;
  final suffix = hour24 < 12 ? 'ص' : 'م';
  return '$hour:${twoDigits(local.minute)} $suffix';
}

String formatDate(DateTime dateTime) {
  final local = dateTime.toLocal();
  return '${local.year}/${twoDigits(local.month)}/${twoDigits(local.day)}';
}

/// Same local-day key used by the server for temporary daily permissions.
String dayKey([DateTime? now]) {
  final local = (now ?? DateTime.now()).toLocal();
  return '${local.year.toString().padLeft(4, '0')}-${twoDigits(local.month)}-${twoDigits(local.day)}';
}

String formatDateTime(DateTime dateTime) =>
    '${formatDate(dateTime)} — ${formatTime(dateTime)}';

String relativeTime(DateTime dateTime) {
  final difference = DateTime.now().difference(dateTime.toLocal());
  if (difference.inSeconds < 45) return 'الآن';
  if (difference.inMinutes < 60) return 'قبل ${difference.inMinutes} د';
  if (difference.inHours < 24) return 'قبل ${difference.inHours} س';
  if (difference.inDays == 1) return 'أمس';
  if (difference.inDays < 7) return 'قبل ${difference.inDays} أيام';
  return formatDate(dateTime);
}

String roleLabel(AppRole role) {
  switch (role) {
    case AppRole.admin:
      return 'مدير';
    case AppRole.supervisor:
      return 'مشرف';
    case AppRole.teacher:
      return 'معلم';
    case AppRole.student:
      return 'طالب';
  }
}

String memberStatusLabel(MemberStatus status) {
  switch (status) {
    case MemberStatus.active:
      return 'نشط';
    case MemberStatus.frozen:
      return 'مجمّد';
    case MemberStatus.removed:
      return 'مُزال';
  }
}

String messageStatusLabel(MessageStatus status) {
  switch (status) {
    case MessageStatus.pending:
      return 'بانتظار موافقة المعلم';
    case MessageStatus.visible:
      return 'ظاهرة';
    case MessageStatus.hidden:
      return 'مخفية';
    case MessageStatus.deleted:
      return 'محذوفة';
  }
}

String remainingTime(DateTime? until) {
  if (until == null) return '';
  final difference = until.toLocal().difference(DateTime.now());
  if (difference.isNegative) return 'انتهى التجميد';
  final hours = difference.inHours;
  final minutes = difference.inMinutes % 60;
  if (hours > 0) return 'متبقي $hours س و $minutes د';
  return 'متبقي $minutes د';
}
