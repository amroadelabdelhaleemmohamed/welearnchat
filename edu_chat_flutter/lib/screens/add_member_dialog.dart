import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/error_messages.dart';
import '../app/formats.dart';
import '../client.dart';

/// Lets a teacher, supervisor or admin pull an already registered account into
/// the room by email. Accounts are created by self sign-up, never from here.
class AddMemberDialog extends StatefulWidget {
  const AddMemberDialog({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  State<AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<AddMemberDialog> {
  final TextEditingController _controller = TextEditingController();
  List<MemberView> _results = [];
  bool _busy = false;
  bool _searched = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _query => _controller.text.trim();

  Future<void> _search() async {
    if (_query.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final rows = await client.room.searchMembers(widget.roomId, _query);
      if (!mounted) return;
      setState(() {
        _results = rows;
        _searched = true;
      });
    } catch (error) {
      if (mounted) setState(() => _error = describeError(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _add(String email) async {
    if (email.trim().isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final member = await client.room.addMember(widget.roomId, email.trim());
      if (!mounted) return;
      Navigator.of(context).pop(member);
    } catch (error) {
      if (mounted) {
        setState(() => _error = describeError(error));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AlertDialog(
      title: const Text('إضافة عضو إلى الغرفة'),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'العضو يجب أن يكون مسجّلاً بالفعل. اكتب البريد الإلكتروني كاملاً '
              'ثم اضغط «بحث» لتظهر بياناته قبل الإضافة.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: const InputDecoration(
                labelText: 'البريد الإلكتروني أو الاسم',
                prefixIcon: Icon(Icons.alternate_email_rounded),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: TextStyle(color: colors.error)),
            ],
            const SizedBox(height: 12),
            if (_busy) const LinearProgressIndicator(),
            if (_searched && !_busy && _results.isEmpty)
              Text(
                'لا يوجد حساب مطابق. تأكد من البريد أو اطلب من العضو التسجيل أولاً.',
                style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
              ),
            if (_results.isNotEmpty)
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _results.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final view = _results[index];
                    final inRoom = view.member.status != MemberStatus.removed;
                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 16,
                        child: Text(
                          view.fullName.isEmpty
                              ? '؟'
                              : view.fullName.characters.first,
                        ),
                      ),
                      title: Text(view.fullName),
                      subtitle: Text(
                        '${view.email} · ${roleLabel(view.member.role)}',
                      ),
                      trailing: inRoom
                          ? const Text(
                              'بالفعل في الغرفة',
                              style: TextStyle(fontSize: 11),
                            )
                          : TextButton(
                              onPressed: _busy ? null : () => _add(view.email),
                              child: const Text('إضافة'),
                            ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: _busy ? null : _search,
          child: const Text('بحث'),
        ),
        FilledButton(
          onPressed: _busy || _query.isEmpty ? null : () => _add(_query),
          child: const Text('إضافة بالبريد'),
        ),
      ],
    );
  }
}
