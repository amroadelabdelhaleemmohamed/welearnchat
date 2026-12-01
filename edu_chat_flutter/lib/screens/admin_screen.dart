import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/app_state.dart';
import '../app/brand.dart';
import '../app/error_messages.dart';
import '../app/formats.dart';
import '../client.dart';
import 'auth_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 4, vsync: this);

  bool? _globalEnabled;
  List<Room> _rooms = [];
  List<AppUser> _users = [];
  List<ModerationAudit> _audit = [];
  bool _loading = true;

  bool get _isAdmin => appState.isAdmin;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        client.admin.globalChatEnabled(),
        client.admin.rooms(),
        client.admin.users(),
        client.admin.auditLog(null, 100),
      ]);
      setState(() {
        _globalEnabled = results[0] as bool;
        _rooms = results[1] as List<Room>;
        _users = results[2] as List<AppUser>;
        _audit = results[3] as List<ModerationAudit>;
      });
    } catch (error) {
      _showSnack(describeError(error));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _reloadAudit() async {
    try {
      final rows = await client.admin.auditLog(null, 100);
      if (mounted) setState(() => _audit = rows);
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _setGlobal(bool enabled) async {
    try {
      await client.admin.setGlobalChatEnabled(enabled);
      setState(() => _globalEnabled = enabled);
      _showSnack(
        enabled ? 'تم فتح الدردشة للجميع.' : 'تم إغلاق الدردشة للجميع.',
      );
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _setRoomOpen(Room room, bool open) async {
    try {
      final updated = await client.admin.setRoomOpen(room.id!, open);
      setState(() {
        final index = _rooms.indexWhere((r) => r.id == room.id);
        if (index >= 0) _rooms[index] = updated;
      });
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _createRoom() async {
    final name = TextEditingController();
    final grade = TextEditingController();
    final phone = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إنشاء صف جديد'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: 'اسم الصف',
                hintText: 'مثال: الصف الأول الثانوي',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: grade,
              decoration: const InputDecoration(
                labelText: 'المرحلة (اختياري)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'رقم تليفون الغرفة (اختياري)',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('إنشاء'),
          ),
        ],
      ),
    );
    if (result != true) return;
    try {
      final room = await client.admin.createRoom(
        name.text,
        grade.text.trim().isEmpty ? null : grade.text.trim(),
        phone.text.trim().isEmpty ? null : phone.text.trim(),
      );
      setState(() => _rooms.insert(0, room));
      _showSnack('تم إنشاء الصف «${room.name}». سيظهر الآن في قائمة الطلاب.');
      await appState.refresh();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  /// Only accounts already holding the teacher role are offered, as requested.
  /// Students are promoted separately from the accounts tab when needed.
  List<AppUser> get _teacherCandidates =>
      _users.where((user) => user.role == AppRole.teacher).toList();

  /// Room supervisor assignment lists only accounts that already hold the
  /// supervisor role.
  List<AppUser> get _supervisorCandidates =>
      _users.where((user) => user.role == AppRole.supervisor).toList();

  Widget _accountDropdown(
    List<AppUser> users,
    AppUser? selected,
    ValueChanged<AppUser?> onChanged, {
    required String label,
    IconData icon = Icons.person_outline_rounded,
  }) {
    return DropdownButtonFormField<AppUser>(
      // ignore: deprecated_member_use
      value: selected,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      items: [
        for (final user in users)
          DropdownMenuItem<AppUser>(
            value: user,
            child: Text(
              '${user.fullName} — ${user.email} (${roleLabel(user.role)})',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }

  Future<void> _assignTeacher(Room room) async {
    final candidates = _teacherCandidates;
    AppUser? selected;
    final subject = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('إسناد معلم إلى ${room.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (candidates.isEmpty)
                const Text('لا توجد حسابات متاحة لإسنادها كمعلم.')
              else
                _accountDropdown(
                  candidates,
                  selected,
                  (value) => setState(() => selected = value),
                  label: 'اختر المعلم بالاسم',
                  icon: Icons.school_outlined,
                ),
              const SizedBox(height: 12),
              TextField(
                controller: subject,
                decoration: const InputDecoration(
                  labelText: 'التخصص / المادة التي يدرسها (اختياري)',
                  hintText: 'مثال: الرياضيات',
                  prefixIcon: Icon(Icons.book_outlined),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: selected == null
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('إسناد'),
            ),
          ],
        ),
      ),
    );
    final chosen = selected;
    if (result != true || chosen == null) return;
    try {
      final text = subject.text.trim();
      await client.admin.assignTeacher(
        room.id!,
        chosen.email,
        text.isEmpty ? null : text,
      );
      _showSnack('تم إسناد المعلم${text.isEmpty ? '' : ' · $text'}.');
      await _loadAll();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _assignSupervisor(Room room) async {
    final candidates = _supervisorCandidates;
    AppUser? selected;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('تعيين مشرف إلى ${room.name}'),
          content: candidates.isEmpty
              ? const Text('لا توجد حسابات متاحة لتعيينها مشرفاً.')
              : _accountDropdown(
                  candidates,
                  selected,
                  (value) => setState(() => selected = value),
                  label: 'اختر المشرف بالاسم',
                  icon: Icons.shield_outlined,
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: selected == null
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('تعيين'),
            ),
          ],
        ),
      ),
    );
    final chosen = selected;
    if (result != true || chosen == null) return;
    try {
      await client.admin.assignSupervisor(room.id!, chosen.email);
      _showSnack('تم تعيين المشرف للغرفة.');
      await _loadAll();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _clearRoom(Room room) async {
    final controller = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف جميع رسائل الغرفة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'هذا الحذف نهائي ومباشر. لا توجد أرشفة ولا يمكن استرجاع الرسائل.',
              style: TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 12),
            Text('اكتب اسم الغرفة «${room.name}» للتأكيد:'),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'اسم الغرفة'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف نهائي'),
          ),
        ],
      ),
    );
    if (result != true) return;
    try {
      final response = await client.admin.clearRoomMessages(
        room.id!,
        controller.text,
      );
      _showSnack('تم حذف ${response.count ?? 0} رسالة.');
      await _reloadAudit();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _changeRole(AppUser user, AppRole role) async {
    try {
      await client.admin.setUserRole(user.email, role);
      _showSnack('تم تحديث دور ${user.fullName}.');
      await _loadAll();
      await appState.refresh();
    } catch (error) {
      _showSnack(describeError(error));
    }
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
        title: const Text('لوحة الإدارة'),
        bottom: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabs: const [
            Tab(text: 'الإعدادات'),
            Tab(text: 'الصفوف'),
            Tab(text: 'الحسابات'),
            Tab(text: 'سجل التدقيق'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _loadAll,
            tooltip: 'تحديث',
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            tooltip: 'تسجيل الخروج',
            onPressed: () async {
              await appState.signOut();
              if (!context.mounted) return;
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const AuthScreen()),
              );
            },
            icon: const Icon(Icons.logout_rounded),
          ),
          const AppLogo(),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabs,
              children: [
                _settingsTab(),
                _roomsTab(),
                _usersTab(),
                _auditTab(),
              ],
            ),
    );
  }

  Widget _settingsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.power_settings_new_rounded),
                title: const Text('الدردشة العامة'),
                subtitle: const Text(
                  'المفتاح العام بيد المدير. إغلاقه يوقف الإرسال في كل غرف الصفوف، '
                  'وتبقى القراءة متاحة.',
                ),
                value: _globalEnabled ?? true,
                onChanged: _isAdmin ? _setGlobal : null,
              ),
              if (!_isAdmin)
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    'تغيير المفتاح العام متاح للمدير فقط.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.people_alt_outlined),
            title: const Text('أعضاء النظام'),
            subtitle: Text('${_users.length} حساب'),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.meeting_room_outlined),
            title: const Text('غرف الصفوف'),
            subtitle: Text('${_rooms.length} غرفة'),
          ),
        ),
      ],
    );
  }

  Widget _roomsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilledButton.tonalIcon(
          onPressed: _createRoom,
          icon: const Icon(Icons.add_rounded),
          label: const Text('إنشاء صف جديد'),
        ),
        const SizedBox(height: 12),
        if (_rooms.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('لا توجد صفوف بعد.')),
          ),
        for (final room in _rooms)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      room.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'العام ${room.academicYear} · كود ${room.joinCode ?? '—'}'
                      '${room.contactPhone == null || room.contactPhone!.trim().isEmpty ? '' : '\nتليفون الغرفة: ${room.contactPhone}'}',
                    ),
                    trailing: Switch(
                      value: room.isOpen,
                      onChanged: (open) => _setRoomOpen(room, open),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    alignment: WrapAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () => _assignTeacher(room),
                        icon: const Icon(Icons.person_add_alt_1_outlined),
                        label: const Text('إسناد معلم'),
                      ),
                      TextButton.icon(
                        onPressed: () => _assignSupervisor(room),
                        icon: const Icon(Icons.shield_outlined),
                        label: const Text('تعيين مشرف للغرفة'),
                      ),
                      TextButton.icon(
                        onPressed: () => _clearRoom(room),
                        icon: const Icon(Icons.delete_sweep_outlined),
                        label: const Text('حذف كل الرسائل'),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _promoteSupervisor() async {
    final candidates = _supervisorCandidates;
    AppUser? selected;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('تعيين مشرف'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('اختر المشرف المسجّل من القائمة.'),
              const SizedBox(height: 12),
              if (candidates.isEmpty)
                const Text('لا يوجد مشرفون متاحون.')
              else
                _accountDropdown(
                  candidates,
                  selected,
                  (value) => setState(() => selected = value),
                  label: 'اختر المشرف بالاسم',
                  icon: Icons.shield_outlined,
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: selected == null
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('تعيين'),
            ),
          ],
        ),
      ),
    );
    final chosen = selected;
    if (result != true || chosen == null) return;
    try {
      await client.admin.setUserRole(chosen.email, AppRole.supervisor);
      _showSnack('تم تعيين المشرف.');
      await _loadAll();
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Widget _usersTab() {
    return Column(
      children: [
        if (_isAdmin)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: FilledButton.tonalIcon(
              onPressed: _promoteSupervisor,
              icon: const Icon(Icons.shield_outlined),
              label: const Text('تعيين مشرف من الحسابات المسجّلة'),
            ),
          ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _users.length,
            separatorBuilder: (_, _) => const SizedBox(height: 6),
            itemBuilder: (context, index) {
              final user = _users[index];
              final details =
                  [
                        user.instituteName,
                        user.departmentName,
                        user.regionName,
                        user.phoneNumber,
                      ]
                      .where(
                        (value) => value != null && value.trim().isNotEmpty,
                      )
                      .join(' · ');
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      user.fullName.isEmpty
                          ? '؟'
                          : user.fullName.substring(0, 1),
                    ),
                  ),
                  title: Text(user.fullName),
                  subtitle: Text(
                    '${user.email}\n${roleLabel(user.role)}'
                    '${details.isEmpty ? '' : '\n$details'}',
                  ),
                  isThreeLine: true,
                  trailing: _isAdmin
                      ? PopupMenuButton<AppRole>(
                          onSelected: (role) => _changeRole(user, role),
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: AppRole.student,
                              child: Text('طالب'),
                            ),
                            PopupMenuItem(
                              value: AppRole.teacher,
                              child: Text('معلم'),
                            ),
                            PopupMenuItem(
                              value: AppRole.supervisor,
                              child: Text('مشرف'),
                            ),
                            PopupMenuItem(
                              value: AppRole.admin,
                              child: Text('مدير'),
                            ),
                          ],
                        )
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _auditTab() {
    if (_audit.isEmpty) {
      return const Center(child: Text('سجل التدقيق فارغ.'));
    }
    return RefreshIndicator(
      onRefresh: _reloadAudit,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _audit.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final entry = _audit[index];
          return ListTile(
            leading: const Icon(Icons.history_rounded),
            title: Text('${entry.actorName} — ${entry.action}'),
            subtitle: Text(
              '${entry.details ?? ''}'
              '${entry.details != null ? '\n' : ''}'
              '${formatDateTime(entry.createdAt)}',
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}
