// End-to-end smoke test against a locally running server.
// Run from edu_chat_flutter: dart run tool/smoke_test.dart
import 'dart:async';
import 'dart:io';

import 'package:edu_chat_client/edu_chat_client.dart';

class _TokenProvider implements ClientAuthKeyProvider {
  _TokenProvider(this.token);

  final String token;

  @override
  Future<String?> get authHeaderValue async =>
      wrapAsBearerAuthHeaderValue(token);
}

Future<void> main() async {
  final host = 'http://localhost:8080';
  var passed = 0;
  var failed = 0;

  void check(String name, bool condition) {
    if (condition) {
      passed++;
      stdout.writeln('PASS  $name');
    } else {
      failed++;
      stdout.writeln('FAIL  $name');
    }
  }

  Future<void> expectError(
    String name,
    Future<void> Function() action,
    String code,
  ) async {
    try {
      await action();
      check('$name (expected $code, nothing thrown)', false);
    } on AppException catch (error) {
      check('$name -> ${error.code}', error.code == code);
    } catch (error) {
      check('$name (unexpected $error)', false);
    }
  }

  final admin = Client(host);
  final stamp = DateTime.now().millisecondsSinceEpoch;
  const adminEmail = 'admin@test.local';
  const password = 'password123';

  try {
    try {
      await admin.account.register(
        adminEmail,
        password,
        'مدير الاختبار',
        null,
        null,
        null,
        null,
        null,
      );
    } on AppException catch (error) {
      if (error.code != 'email_taken') rethrow;
    }
    final adminAuth = await admin.emailIdp.login(
      email: adminEmail,
      password: password,
    );
    admin.authKeyProvider = _TokenProvider(adminAuth.token);

    final me = await admin.account.me();
    check('admin profile exists', me != null && me.role == AppRole.admin);

    final roomsBefore = await admin.room.myRooms();
    check(
      'announcements room exists',
      roomsBefore.any((v) => v.room.type == RoomType.announcements),
    );

    final room = await admin.admin.createRoom(
      'الصف الأول الثانوي $stamp',
      'الأول الثانوي',
      '0101234567$stamp',
    );
    check('room has a 6 digit join code', room.joinCode?.length == 6);
    check(
      'room stores its contact phone',
      room.contactPhone == '0101234567$stamp',
    );

    final publicClient = Client(host);
    final catalog = await publicClient.catalog.load();
    check(
      'public catalog lists the new class',
      catalog.classes.any((item) => item.id == room.id),
    );
    check('catalog does not require an admin', !catalog.needsAdmin);

    final otherRoom = await admin.admin.createRoom(
      'الصف الثاني الثانوي $stamp',
      'الثاني الثانوي',
      '0102222222$stamp',
    );

    final student = Client(host);
    final studentEmail = 'student$stamp@test.local';
    await student.account.register(
      studentEmail,
      password,
      'طالب الاختبار',
      room.id,
      'معهد الاختبار',
      'الإدارة التعليمية',
      'المنطقة الوسطى',
      '0109876543$stamp',
    );
    final studentAuth = await student.emailIdp.login(
      email: studentEmail,
      password: password,
    );
    student.authKeyProvider = _TokenProvider(studentAuth.token);

    final studentProfile = await student.account.me();
    check(
      'registration stores the personal details',
      studentProfile?.instituteName == 'معهد الاختبار' &&
          studentProfile?.departmentName == 'الإدارة التعليمية' &&
          studentProfile?.regionName == 'المنطقة الوسطى' &&
          studentProfile?.phoneNumber == '0109876543$stamp',
    );

    final updatedProfile = await student.account.updateProfile(
      'طالب الاختبار المحدّث',
      'معهد محدّث',
      null,
      null,
      '0111111111$stamp',
    );
    check(
      'profile update saves the new details',
      updatedProfile.fullName == 'طالب الاختبار المحدّث' &&
          updatedProfile.instituteName == 'معهد محدّث' &&
          updatedProfile.phoneNumber == '0111111111$stamp',
    );

    final otherStudent = Client(host);
    final otherEmail = 'other$stamp@test.local';
    await otherStudent.account.register(
      otherEmail,
      password,
      'الطالب الثاني',
      room.id,
      null,
      null,
      null,
      null,
    );
    final otherAuth = await otherStudent.emailIdp.login(
      email: otherEmail,
      password: password,
    );
    otherStudent.authKeyProvider = _TokenProvider(otherAuth.token);
    final otherProfile = await otherStudent.account.me();
    final otherId = otherProfile!.id!;

    final supervisorEmail = 'supervisor$stamp@test.local';
    await admin.account.register(
      supervisorEmail,
      password,
      'مشرف الاختبار',
      room.id,
      null,
      null,
      null,
      null,
    );
    await admin.admin.assignSupervisor(room.id!, supervisorEmail);
    final membersAfterAssign = await admin.room.members(room.id!);
    check(
      'supervisor can be assigned to a room',
      membersAfterAssign.any(
        (m) =>
            m.email == supervisorEmail && m.member.role == AppRole.supervisor,
      ),
    );

    final supervisor = Client(host);
    final supervisorAuth = await supervisor.emailIdp.login(
      email: supervisorEmail,
      password: password,
    );
    supervisor.authKeyProvider = _TokenProvider(supervisorAuth.token);
    final supervisorProfile = await supervisor.account.me();
    check(
      'supervisor role is active',
      supervisorProfile?.role == AppRole.supervisor,
    );
    var supervisorOpenedAnyRoom = false;
    try {
      await supervisor.message.history(otherRoom.id!, null, 50);
      supervisorOpenedAnyRoom = true;
    } catch (_) {
      // The next check reports the failure.
    }
    check(
      'supervisor can open a room without a membership row',
      supervisorOpenedAnyRoom,
    );

    final teacherEmail = 'teacher$stamp@test.local';
    await admin.account.register(
      teacherEmail,
      password,
      'معلم الاختبار',
      room.id,
      null,
      null,
      null,
      null,
    );
    final assignedTeacher = await admin.admin.assignTeacher(
      room.id!,
      teacherEmail,
      'الرياضيات',
    );
    check(
      'teacher assignment stores the subject',
      assignedTeacher.subjectName == 'الرياضيات',
    );
    final editedSubject = await admin.admin.setTeacherSubject(
      room.id!,
      assignedTeacher.userId,
      'العلوم',
    );
    check(
      'teacher subject can be edited',
      editedSubject.subjectName == 'العلوم',
    );

    final teacher = Client(host);
    final teacherAuth = await teacher.emailIdp.login(
      email: teacherEmail,
      password: password,
    );
    teacher.authKeyProvider = _TokenProvider(teacherAuth.token);
    final teacherMessage = await teacher.message.send(
      room.id!,
      'رسالة المعلم $stamp',
    );
    check(
      'teacher messages carry role and subject',
      teacherMessage.senderRole == AppRole.teacher &&
          teacherMessage.subjectName == 'العلوم',
    );
    final historyWithTeacher = await student.message.history(
      room.id!,
      null,
      50,
    );
    check(
      'students receive the teacher subject with the message',
      historyWithTeacher.any(
        (m) => m.id == teacherMessage.id && m.subjectName == 'العلوم',
      ),
    );

    final studentRooms = await student.room.myRooms();
    check(
      'student joined the class room',
      studentRooms.any((v) => v.room.id == room.id),
    );

    final pending = await student.message.send(room.id!, 'رسالة اختبار');
    check(
      'student message starts pending',
      pending.status == MessageStatus.pending,
    );

    final queue = await admin.moderation.pending(room.id!);
    check(
      'pending queue contains the message',
      queue.any((m) => m.id == pending.id),
    );

    final approved = await admin.moderation.approve(pending.id!);
    check(
      'approval makes the message visible',
      approved.status == MessageStatus.visible,
    );

    final history = await student.message.history(room.id!, null, 50);
    check(
      'student history shows approved message',
      history.any((m) => m.id == pending.id),
    );

    final roomEvents = <ChatEvent>[];
    final roomSub = student.stream.watchRoom(room.id!).listen(roomEvents.add);
    final moderationEvents = <ChatEvent>[];
    final moderationSub = admin.stream
        .watchModeration(room.id!)
        .listen(moderationEvents.add);
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final liveMessage = await admin.message.send(
      room.id!,
      'رسالة مباشرة $stamp',
    );
    await Future<void>.delayed(const Duration(milliseconds: 900));
    check(
      'room stream delivers new messages',
      roomEvents.any((e) => e.message?.id == liveMessage.id),
    );

    await Future<void>.delayed(const Duration(seconds: 3));
    final studentPending = await student.message.send(
      room.id!,
      'رسالة مراجعة $stamp',
    );
    await Future<void>.delayed(const Duration(milliseconds: 900));
    check(
      'moderation stream delivers pending messages',
      moderationEvents.any((e) => e.message?.id == studentPending.id),
    );
    await roomSub.cancel();
    await moderationSub.cancel();

    final otherPending = await otherStudent.message.send(
      room.id!,
      'رسالة طالب آخر $stamp',
    );
    final adminHistory = await admin.message.history(room.id!, null, 50);
    check(
      'moderator sees pending messages from all students',
      adminHistory.any((m) => m.id == otherPending.id),
    );
    final supervisorHistory = await supervisor.message.history(
      room.id!,
      null,
      50,
    );
    check(
      'supervisor sees pending messages from all students',
      supervisorHistory.any((m) => m.id == otherPending.id),
    );

    final studentHistoryBefore = await student.message.history(
      room.id!,
      null,
      50,
    );
    check(
      'student does not see another student pending message by default',
      !studentHistoryBefore.any((m) => m.id == otherPending.id),
    );
    check(
      'student still sees their own pending message',
      studentHistoryBefore.any((m) => m.id == studentPending.id),
    );

    final allowedBefore = await admin.moderation.allowedStudentsToday(
      room.id!,
    );
    check(
      'daily permission list starts empty',
      !allowedBefore.contains(otherId),
    );
    await expectError(
      'student cannot grant daily permission',
      () => student.moderation.setStudentMessagesVisible(
        room.id!,
        otherId,
        true,
      ),
      'not_moderator',
    );

    final updatedMember = await admin.moderation.setStudentMessagesVisible(
      room.id!,
      otherId,
      true,
    );
    check(
      'daily permission is stored on the student membership',
      updatedMember.studentMessagesVisibleOn != null,
    );
    final allowedAfter = await admin.moderation.allowedStudentsToday(
      room.id!,
    );
    check(
      'allowedStudentsToday lists the allowed student',
      allowedAfter.contains(otherId),
    );
    final studentHistoryAllowed = await student.message.history(
      room.id!,
      null,
      50,
    );
    check(
      'daily permission shows the student pending messages',
      studentHistoryAllowed.any((m) => m.id == otherPending.id),
    );

    final allowedEvents = <ChatEvent>[];
    final allowedSub = student.stream
        .watchRoom(room.id!)
        .listen(allowedEvents.add);
    await Future<void>.delayed(const Duration(seconds: 3));
    final allowedLive = await otherStudent.message.send(
      room.id!,
      'رسالة بعد السماح $stamp',
    );
    await Future<void>.delayed(const Duration(milliseconds: 900));
    check(
      'new messages from allowed student reach the room stream',
      allowedEvents.any((e) => e.message?.id == allowedLive.id),
    );

    await admin.moderation.setStudentMessagesVisible(
      room.id!,
      otherId,
      false,
    );
    final allowedAfterRevoke = await admin.moderation.allowedStudentsToday(
      room.id!,
    );
    check(
      'revoking removes the student from the daily list',
      !allowedAfterRevoke.contains(otherId),
    );
    final studentHistoryRevoked = await student.message.history(
      room.id!,
      null,
      50,
    );
    check(
      'revoking hides the student pending messages again',
      !studentHistoryRevoked.any(
        (m) => m.id == otherPending.id || m.id == allowedLive.id,
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 600));
    check(
      'revoking broadcasts message removal',
      allowedEvents.any(
        (e) =>
            e.kind == ChatEventKind.messageRemoved &&
            e.message?.id == allowedLive.id,
      ),
    );
    await allowedSub.cancel();

    final members = await admin.room.members(room.id!);
    final studentMember = members.firstWhere((m) => m.email == studentEmail);
    await admin.moderation.freeze(studentMember.member.id!);
    await expectError(
      'frozen student cannot send',
      () => student.message.send(room.id!, 'أثناء التجميد'),
      'member_frozen',
    );
    await admin.moderation.unfreeze(studentMember.member.id!);

    final announcement = await admin.message.send(
      roomsBefore
          .firstWhere((v) => v.room.type == RoomType.announcements)
          .room
          .id!,
      'إعلان تجريبي',
    );
    check(
      'admin can post announcements',
      announcement.status == MessageStatus.visible,
    );

    await expectError(
      'student cannot post announcements',
      () => student.message.send(
        roomsBefore
            .firstWhere((v) => v.room.type == RoomType.announcements)
            .room
            .id!,
        'محاولة طالب',
      ),
      'announcements_only',
    );

    await expectError(
      'clear room rejects wrong confirmation',
      () => admin.admin.clearRoomMessages(room.id!, 'كلمة خاطئة'),
      'confirmation_mismatch',
    );

    final cleared = await admin.admin.clearRoomMessages(room.id!, room.name);
    check('clear room deletes messages', (cleared.count ?? 0) >= 1);

    final secondAssignment = await admin.admin.assignTeacher(
      otherRoom.id!,
      teacherEmail,
      'اللغة العربية',
    );
    final secondTeacherMessage = await teacher.message.send(
      otherRoom.id!,
      'رسالة المعلم في الصف الثاني $stamp',
    );
    check(
      'teacher subject follows the teacher into another room',
      secondAssignment.subjectName == 'اللغة العربية' &&
          secondTeacherMessage.subjectName == 'اللغة العربية',
    );

    final audit = await admin.admin.auditLog(room.id!, 50);
    check('audit log recorded the clear', audit.isNotEmpty);

    final studentView = (await student.room.myRooms()).firstWhere(
      (v) => v.room.id == room.id,
    );
    check(
      'global chat switch is reported to clients',
      studentView.isChatEnabled == true,
    );
  } catch (error, stackTrace) {
    failed++;
    stdout.writeln('FAIL  unexpected error: $error');
    stdout.writeln(stackTrace);
  } finally {
    admin.close();
  }

  stdout.writeln('\n$passed passed, $failed failed');
  if (failed > 0) {
    exitCode = 1;
  }
}
