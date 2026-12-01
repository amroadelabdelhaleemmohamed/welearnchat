import 'package:edu_chat_client/edu_chat_client.dart';

/// Arabic text for the error codes thrown by the server.
const Map<String, String> _messages = {
  'unauthorized': 'انتهت الجلسة. سجّل الدخول من جديد.',
  'profile_missing': 'لا يوجد ملف شخصي مرتبط بهذا الحساب.',
  'account_disabled': 'تم تعطيل هذا الحساب. راجع إدارة المدرسة.',
  'not_member': 'أنت لست عضواً في هذه الغرفة.',
  'not_moderator': 'هذا الإجراء متاح للمعلم أو المشرف فقط.',
  'not_admin': 'هذا الإجراء متاح لمدير المدرسة فقط.',
  'member_frozen': 'تم تجميدك مؤقتاً ولا يمكنك الإرسال الآن.',
  'member_removed': 'تمت إزالتك من هذه الغرفة.',
  'chat_closed': 'الدردشة مغلقة حالياً. يمكنك القراءة فقط.',
  'room_closed': 'هذه الغرفة مغلقة حالياً.',
  'announcements_only': 'النشر في الإعلانات متاح للمشرف والمدير فقط.',
  'invalid_join_code': 'كود الصف غير صحيح.',
  'class_required': 'اختر الصف الخاص بك قبل إنشاء الحساب.',
  'class_not_found': 'الصف المختار غير موجود. حدّث القائمة ثم حاول مرة أخرى.',
  'email_taken': 'هذا البريد مسجّل مسبقاً.',
  'weak_password': 'كلمة المرور يجب أن تكون 8 أحرف على الأقل.',
  'invalid_email': 'البريد الإلكتروني غير صحيح.',
  'empty_message': 'لا يمكن إرسال رسالة فارغة.',
  'message_too_long': 'الرسالة طويلة جداً (الحد 1000 حرف).',
  'rate_limited': 'أرسلت رسائل كثيرة بسرعة. انتظر قليلاً ثم حاول.',
  'not_found': 'العنصر المطلوب غير موجود.',
  'confirmation_mismatch': 'نص التأكيد غير مطابق.',
  'wrong_state': 'لا يمكن تنفيذ هذا الإجراء في الحالة الحالية.',
  'last_admin': 'لا يمكن إزالة آخر مدير في النظام.',
};

/// Converts any error coming from the client into a readable Arabic message.
String describeError(Object error) {
  if (error is AppException) {
    final message = _messages[error.code];
    if (message != null) return message;
    return error.details?.isNotEmpty == true
        ? error.details!
        : 'حدث خطأ غير متوقع (${error.code}).';
  }

  final text = error.toString();
  if (text.contains('invalidCredentials')) {
    return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
  }
  if (text.contains('tooManyAttempts')) {
    return 'محاولات كثيرة. انتظر قليلاً ثم حاول مرة أخرى.';
  }
  if (text.contains('SocketException') ||
      text.contains('Connection refused') ||
      text.contains('Failed host lookup')) {
    return 'تعذر الاتصال بالسيرفر. تأكد من تشغيله ومن الشبكة.';
  }
  return 'حدث خطأ غير متوقع. حاول مرة أخرى.';
}
