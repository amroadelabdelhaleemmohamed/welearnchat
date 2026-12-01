import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/error_messages.dart';
import '../app/formats.dart';
import '../client.dart';

/// Read-only class roster, opened from the gear icon beside the room name.
/// It shows names and counts for every role without exposing contact details.
class RoomRosterDialog extends StatefulWidget {
  const RoomRosterDialog({super.key, required this.view});

  final RoomView view;

  @override
  State<RoomRosterDialog> createState() => _RoomRosterDialogState();
}

class _RoomRosterDialogState extends State<RoomRosterDialog> {
  List<MemberView> _members = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final rows = await client.room.roster(widget.view.room.id!);
      if (!mounted) return;
      setState(() {
        _members = rows;
      });
    } catch (error) {
      if (mounted) setState(() => _error = describeError(error));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = _withRole(AppRole.student);
    final teachers = _withRole(AppRole.teacher);
    final supervisors = _withRole(AppRole.supervisor);
    final admins = _withRole(AppRole.admin);

    return AlertDialog(
      title: Text('أعضاء ${widget.view.room.name}'),
      content: SizedBox(
        width: 520,
        child: _loading
            ? const SizedBox(
                height: 240,
                child: Center(child: CircularProgressIndicator()),
              )
            : _error != null
            ? SingleChildScrollView(child: Text(_error!))
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _stat(
                          'الإجمالي',
                          _members.length,
                          Icons.people_outline_rounded,
                        ),
                        _stat(
                          'الطلاب',
                          students.length,
                          Icons.school_outlined,
                        ),
                        _stat(
                          'المعلمون',
                          teachers.length,
                          Icons.book_outlined,
                        ),
                        _stat(
                          'المشرفون',
                          supervisors.length,
                          Icons.shield_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _section('الطلاب', Icons.school_outlined, students),
                    const SizedBox(height: 12),
                    _section(
                      'المعلمون',
                      Icons.book_outlined,
                      teachers,
                      showSubject: true,
                    ),
                    const SizedBox(height: 12),
                    _section(
                      'المشرفون',
                      Icons.shield_outlined,
                      supervisors,
                    ),
                    if (admins.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _section(
                        'المديرون',
                        Icons.admin_panel_settings_outlined,
                        admins,
                      ),
                    ],
                  ],
                ),
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إغلاق'),
        ),
      ],
    );
  }

  List<MemberView> _withRole(AppRole role) =>
      _members.where((item) => item.member.role == role).toList();

  Widget _stat(String label, int count, IconData icon) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: 108,
      child: Card(
        color: colors.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          child: Column(
            children: [
              Icon(icon, size: 20, color: colors.onPrimaryContainer),
              const SizedBox(height: 4),
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colors.onPrimaryContainer,
                ),
              ),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(
    String title,
    IconData icon,
    List<MemberView> items, {
    bool showSubject = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: colors.primary),
            const SizedBox(width: 6),
            Text(
              '$title (${items.length})',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: Text(
              'لا يوجد $title',
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
            ),
          )
        else
          ...items.map((item) {
            final subject = (item.member.subjectName ?? '').trim();
            final subtitle = showSubject && subject.isNotEmpty
                ? 'المادة: $subject · ${memberStatusLabel(item.member.status)}'
                : memberStatusLabel(item.member.status);
            return ListTile(
              dense: true,
              leading: CircleAvatar(
                radius: 16,
                child: Text(
                  item.fullName.isEmpty ? '؟' : item.fullName.characters.first,
                ),
              ),
              title: Text(item.fullName),
              subtitle: Text(subtitle),
            );
          }),
      ],
    );
  }
}
