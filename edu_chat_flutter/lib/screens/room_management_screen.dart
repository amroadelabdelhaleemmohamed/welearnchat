import 'dart:async';

import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/app_state.dart';
import '../app/brand.dart';
import '../app/error_messages.dart';
import '../app/formats.dart';
import '../client.dart';
import 'add_member_dialog.dart';

class RoomManagementScreen extends StatefulWidget {
  const RoomManagementScreen({super.key, required this.view});

  final RoomView view;

  @override
  State<RoomManagementScreen> createState() => _RoomManagementScreenState();
}

class _RoomManagementScreenState extends State<RoomManagementScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 3, vsync: this);
  late RoomView _view = widget.view;

  List<ChatMessage> _pending = [];
  List<MemberView> _members = [];
  final Set<UuidValue> _allowedStudentIds = {};
  bool _loadingPending = true;
  bool _loadingMembers = true;
  StreamSubscription<ChatEvent>? _moderationSub;
  int _pendingCount = 0;

  bool get _isSupervisor => appState.isSupervisor;

  @override
  void initState() {
    super.initState();
    _pendingCount = _view.pendingCount;
    _loadPending();
    _loadMembers();
    _loadAllowedStudents();
    _moderationSub = client.stream
        .watchModeration(_view.room.id!)
        .listen(_onModerationEvent);
  }

  @override
  void dispose() {
    _moderationSub?.cancel();
    _tabs.dispose();
    super.dispose();
  }

  void _onModerationEvent(ChatEvent event) {
    if (!mounted) return;
    switch (event.kind) {
      case ChatEventKind.pendingNew:
        final message = event.message;
        if (message != null) {
          setState(() {
            _pending.add(message);
            _pendingCount = event.count ?? _pending.length;
          });
        }
      case ChatEventKind.queueCountChanged:
        setState(() => _pendingCount = event.count ?? _pendingCount);
      case ChatEventKind.systemNotice:
        if (event.text != null) _showSnack(event.text!);
      default:
        break;
    }
  }

  Future<void> _loadPending() async {
    setState(() => _loadingPending = true);
    try {
      final rows = await client.moderation.pending(_view.room.id!);
      rows.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      setState(() {
        _pending = rows;
        _pendingCount = rows.length;
      });
    } catch (error) {
      _showSnack(describeError(error));
    } finally {
      if (mounted) setState(() => _loadingPending = false);
    }
  }

  Future<void> _loadMembers() async {
    setState(() => _loadingMembers = true);
    try {
      final rows = await client.room.members(_view.room.id!);
      setState(() => _members = rows);
    } catch (error) {
      _showSnack(describeError(error));
    } finally {
      if (mounted) setState(() => _loadingMembers = false);
    }
  }

  Future<void> _loadAllowedStudents() async {
    try {
      final ids = await client.moderation.allowedStudentsToday(
        _view.room.id!,
      );
      if (!mounted) return;
      setState(() {
        _allowedStudentIds
          ..clear()
          ..addAll(ids);
      });
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _approve(ChatMessage message) async {
    try {
      await client.moderation.approve(message.id!);
      setState(() {
        _pending.removeWhere((m) => m.id == message.id);
        _pendingCount = _pending.length;
      });
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _hide(ChatMessage message) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('إخفاء الرسالة'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'سبب الإخفاء (اختياري)',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('إخفاء'),
            ),
          ],
        );
      },
    );
    if (reason == null) return;
    try {
      await client.moderation.hide(
        message.id!,
        reason.trim().isEmpty ? null : reason.trim(),
      );
      setState(() {
        _pending.removeWhere((m) => m.id == message.id);
        _pendingCount = _pending.length;
      });
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _memberAction(
    MemberView view,
    String action,
  ) async {
    final name = view.fullName;
    final confirmed = await _confirm(
      switch (action) {
        'freeze' => 'تجميد $name لمدة 24 ساعة؟ سيظل قادراً على القراءة.',
        'unfreeze' => 'رفع التجميد عن $name؟',
        'remove' => 'إزالة $name من الغرفة؟ سيفقد القراءة والكتابة.',
        'restore' => 'إعادة $name إلى الغرفة؟',
        'show_today' =>
          'السماح بإظهار رسائل $name في الغرفة اليوم فقط؟ يعود الإعداد للإخفاء غداً تلقائياً.',
        'hide_today' => 'إيقاف إظهار رسائل $name في الغرفة؟',
        _ => 'هل تريد المتابعة؟',
      },
    );
    if (!confirmed) return;

    try {
      final id = view.member.id!;
      switch (action) {
        case 'freeze':
          await client.moderation.freeze(id);
        case 'unfreeze':
          await client.moderation.unfreeze(id);
        case 'remove':
          await client.moderation.remove(id);
        case 'restore':
          await client.moderation.restore(id);
        case 'show_today':
        case 'hide_today':
          await client.moderation.setStudentMessagesVisible(
            _view.room.id!,
            view.member.userId,
            action == 'show_today',
          );
      }
      await _loadMembers();
      await _loadAllowedStudents();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _editSubject(MemberView view) async {
    final controller = TextEditingController(
      text: view.member.subjectName ?? '',
    );
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('مادة ${view.fullName}'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'التخصص / المادة التي يدرسها',
            hintText: 'مثال: الرياضيات',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
    if (result != true) return;
    try {
      final text = controller.text.trim();
      await client.admin.setTeacherSubject(
        _view.room.id!,
        view.member.userId,
        text.isEmpty ? null : text,
      );
      await _loadMembers();
      _showSnack(
        text.isEmpty ? 'تمت إزالة المادة.' : 'تم حفظ المادة: $text',
      );
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _rotateCode() async {
    final confirmed = await _confirm(
      'توليد كود جديد سيبطل الكود القديم فوراً. هل تريد المتابعة؟',
    );
    if (!confirmed) return;
    try {
      final room = await client.room.rotateJoinCode(_view.room.id!);
      setState(() => _view = _view.copyWith(room: room));
      _showSnack('تم توليد كود جديد: ${room.joinCode}');
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _setRoomOpen(bool open) async {
    try {
      final room = await client.admin.setRoomOpen(_view.room.id!, open);
      setState(() {
        _view = _view.copyWith(
          room: room,
          isChatEnabled: room.isOpen,
        );
      });
      _showSnack(open ? 'تم فتح الغرفة.' : 'تم إغلاق الغرفة.');
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<bool> _confirm(String message) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showSnack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة ${_view.room.name}'),
        bottom: TabBar(
          controller: _tabs,
          tabs: [
            Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('المراجعة'),
                  if (_pendingCount > 0) ...[
                    const SizedBox(width: 6),
                    Badge(label: Text('$_pendingCount')),
                  ],
                ],
              ),
            ),
            const Tab(text: 'الأعضاء'),
            const Tab(text: 'الغرفة'),
          ],
        ),
        actions: const [AppLogo()],
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _pendingTab(),
          _membersTab(),
          _roomTab(),
        ],
      ),
    );
  }

  Widget _pendingTab() {
    if (_loadingPending) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_pending.isEmpty) {
      return const Center(child: Text('لا توجد رسائل بانتظار المراجعة.'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _pending.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final message = _pending[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        message.senderName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      relativeTime(message.createdAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(message.content, style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _hide(message),
                      icon: const Icon(Icons.visibility_off_outlined),
                      label: const Text('إخفاء'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: () => _approve(message),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('موافقة'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openAddMember() async {
    final added = await showDialog<MemberView>(
      context: context,
      builder: (_) => AddMemberDialog(roomId: _view.room.id!),
    );
    if (added == null || !mounted) return;
    _showSnack('تمت إضافة ${added.fullName} إلى الغرفة.');
    await _loadMembers();
  }

  Widget _membersTab() {
    if (_loadingMembers) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_members.length} عضو في الغرفة',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: _openAddMember,
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                label: const Text('إضافة عضو'),
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await _loadMembers();
              await _loadAllowedStudents();
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _members.length,
              separatorBuilder: (_, _) => const SizedBox(height: 6),
              itemBuilder: (context, index) {
                final view = _members[index];
                final isStudent = view.member.role == AppRole.student;
                final subject =
                    view.member.role == AppRole.teacher &&
                        (view.member.subjectName ?? '').trim().isNotEmpty
                    ? ' · ${view.member.subjectName}'
                    : '';
                final allowedToday = _allowedStudentIds.contains(
                  view.member.userId,
                );
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        view.fullName.isEmpty
                            ? '؟'
                            : view.fullName.characters.first,
                      ),
                    ),
                    title: isStudent
                        ? InkWell(
                            onTap: () => _memberAction(
                              view,
                              allowedToday ? 'hide_today' : 'show_today',
                            ),
                            borderRadius: BorderRadius.circular(4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  view.fullName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  allowedToday
                                      ? Icons.visibility_rounded
                                      : Icons.visibility_off_outlined,
                                  size: 15,
                                ),
                              ],
                            ),
                          )
                        : Text(view.fullName),
                    subtitle: Text(
                      '${roleLabel(view.member.role)}$subject · ${memberStatusLabel(view.member.status)}'
                      '${view.member.status == MemberStatus.frozen ? ' · ${remainingTime(view.member.frozenUntil)}' : ''}'
                      '${isStudent ? ' · ${allowedToday ? 'تظهر رسائله اليوم' : 'رسائله مخفية اليوم'}' : ''}\n${view.email}',
                    ),
                    isThreeLine: true,
                    trailing: _memberMenu(view),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _memberMenu(MemberView view) {
    final status = view.member.status;
    final isStudent = view.member.role == AppRole.student;
    final allowedToday = _allowedStudentIds.contains(view.member.userId);
    return PopupMenuButton<String>(
      onSelected: (action) {
        if (action == 'edit_subject') {
          _editSubject(view);
          return;
        }
        _memberAction(view, action);
      },
      itemBuilder: (context) => [
        if (view.member.role == AppRole.teacher)
          const PopupMenuItem(
            value: 'edit_subject',
            child: Text('تعديل التخصص / المادة'),
          ),
        if (isStudent && !allowedToday)
          const PopupMenuItem(
            value: 'show_today',
            child: Text('إظهار رسائل الطالب اليوم'),
          ),
        if (isStudent && allowedToday)
          const PopupMenuItem(
            value: 'hide_today',
            child: Text('إيقاف إظهار رسائل الطالب'),
          ),
        if (status == MemberStatus.active)
          const PopupMenuItem(
            value: 'freeze',
            child: Text('تجميد 24 ساعة'),
          ),
        if (status == MemberStatus.frozen)
          const PopupMenuItem(
            value: 'unfreeze',
            child: Text('رفع التجميد'),
          ),
        if (status != MemberStatus.removed)
          const PopupMenuItem(
            value: 'remove',
            child: Text('إزالة من الغرفة'),
          ),
        if (status == MemberStatus.removed)
          const PopupMenuItem(
            value: 'restore',
            child: Text('إعادة إلى الغرفة'),
          ),
      ],
    );
  }

  Widget _roomTab() {
    final room = _view.room;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'كود الصف',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                SelectableText(
                  room.joinCode ?? '—',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    letterSpacing: 8,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'يستخدمه الطلاب للانضمام إلى الصف.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: room.joinCode == null
                          ? null
                          : () async {
                              await Clipboard.setData(
                                ClipboardData(text: room.joinCode!),
                              );
                              _showSnack('تم نسخ الكود.');
                            },
                      icon: const Icon(Icons.copy_rounded),
                      label: const Text('نسخ'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _rotateCode,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('توليد كود جديد'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.public_rounded),
                title: const Text('حالة الغرفة'),
                subtitle: Text(room.isOpen ? 'مفتوحة' : 'مغلقة'),
              ),
              if (_isSupervisor)
                SwitchListTile(
                  title: const Text('فتح الغرفة للإرسال'),
                  subtitle: const Text(
                    'الإغلاق يمنع الإرسال فقط، والقراءة تبقى متاحة.',
                  ),
                  value: room.isOpen,
                  onChanged: _setRoomOpen,
                ),
              ListTile(
                leading: const Icon(Icons.rule_rounded),
                title: const Text('سياسة رسائل الطلاب'),
                subtitle: Text(
                  room.studentMessagePolicy == StudentMessagePolicy.preApproval
                      ? 'موافقة مسبقة: لا تظهر رسالة الطالب حتى يوافق المعلم.'
                      : 'إخفاء لاحق: تظهر رسالة الطالب ويمكن إخفاؤها.',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
