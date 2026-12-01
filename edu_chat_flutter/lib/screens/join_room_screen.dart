import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/app_state.dart';
import '../app/brand.dart';
import '../app/error_messages.dart';

class JoinRoomScreen extends StatefulWidget {
  const JoinRoomScreen({super.key});

  @override
  State<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  UuidValue? _selectedClass;
  bool _busy = false;

  Future<void> _join() async {
    final selected = _selectedClass;
    if (selected == null) {
      _showSnack('اختر الصف الخاص بك أولاً.');
      return;
    }
    setState(() => _busy = true);
    try {
      await appState.joinClass(selected);
      await appState.loadCatalog();
      if (mounted) _showSnack('تم الانضمام إلى الصف.');
    } catch (error) {
      if (mounted) _showSnack(describeError(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الانضمام إلى صف'),
        actions: [
          IconButton(
            tooltip: 'تسجيل الخروج',
            onPressed: appState.signOut,
            icon: const Icon(Icons.logout_rounded),
          ),
          IconButton(
            tooltip: 'تحديث الصفوف',
            onPressed: _busy
                ? null
                : () async {
                    try {
                      await appState.loadCatalog();
                    } catch (error) {
                      if (mounted) _showSnack(describeError(error));
                    }
                  },
            icon: const Icon(Icons.refresh_rounded),
          ),
          const AppLogo(),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.school_outlined,
                  size: 64,
                  color: colors.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'أنت لست في صف بعد',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'اختر صفك من القائمة أدناه.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 24),
                ListenableBuilder(
                  listenable: appState,
                  builder: (context, _) {
                    if (appState.availableClasses.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'لا توجد صفوف متاحة حالياً. أعد المحاولة لاحقاً.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: colors.error),
                        ),
                      );
                    }
                    return DropdownButtonFormField<UuidValue>(
                      // ignore: deprecated_member_use
                      value: _selectedClass,
                      decoration: const InputDecoration(
                        labelText: 'الصف',
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                      isExpanded: true,
                      items: [
                        for (final item in appState.availableClasses)
                          DropdownMenuItem<UuidValue>(
                            value: item.id,
                            child: Text(
                              '${item.name} — ${item.academicYear}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (value) =>
                          setState(() => _selectedClass = value),
                    );
                  },
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _busy || _selectedClass == null ? null : _join,
                  icon: _busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.login_rounded),
                  label: const Text('انضمام'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
