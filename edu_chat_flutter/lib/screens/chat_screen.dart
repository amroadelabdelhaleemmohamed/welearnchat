import 'dart:async';

import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/app_state.dart';
import '../app/brand.dart';
import '../app/error_messages.dart';
import '../app/formats.dart';
import '../client.dart';
import 'admin_screen.dart';
import 'profile_screen.dart';
import 'room_management_screen.dart';
import 'room_roster_dialog.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.view});

  final RoomView view;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late RoomView _view = widget.view;
  final _scroll = ScrollController();
  final _input = TextEditingController();
  final _inputFocus = FocusNode();

  final List<ChatMessage> _messages = [];
  StreamSubscription<ChatEvent>? _roomSub;
  StreamSubscription<ChatEvent>? _meSub;
  StreamSubscription<ChatEvent>? _moderationSub;
  Timer? _clock;

  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  bool _sending = false;
  bool _removed = false;
  String? _loadError;
  int _pendingCount = 0;
  final Set<UuidValue> _allowedStudentIds = {};
  String _currentDay = dayKey();

  bool get _isAnnouncements => _view.room.type == RoomType.announcements;

  bool _isMine(ChatMessage message) =>
      appState.user != null && message.senderId == appState.user!.id;

  bool get _canModerate {
    if (_isAnnouncements) return false;
    final memberRole = _view.member?.role;
    return appState.isSupervisor ||
        memberRole == AppRole.teacher ||
        memberRole == AppRole.supervisor ||
        memberRole == AppRole.admin;
  }

  bool get _canPostHere {
    if (_isAnnouncements) return appState.isSupervisor;
    return true;
  }

  MemberStatus get _status => _view.member?.status ?? MemberStatus.active;

  bool get _isFrozen {
    if (_status != MemberStatus.frozen) return false;
    final until = _view.member?.frozenUntil;
    if (until == null) return true;
    return until.isAfter(DateTime.now().toUtc());
  }

  bool get _chatOpen => _view.isChatEnabled;

  @override
  void initState() {
    super.initState();
    _pendingCount = _view.pendingCount;
    _scroll.addListener(_onScroll);
    _loadInitial();
    _subscribe();
    _loadAllowedStudents();
    _clock = Timer.periodic(
      const Duration(seconds: 20),
      (_) {
        if (!mounted) return;
        final today = dayKey();
        if (today != _currentDay) {
          // Daily permissions expire at midnight. Reload so the chat no
          // longer shows yesterday's temporarily allowed messages.
          _currentDay = today;
          _loadInitial();
          _loadAllowedStudents();
        } else {
          setState(() {});
        }
      },
    );
  }

  @override
  void didUpdateWidget(covariant ChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.view.room.id != widget.view.room.id) {
      _view = widget.view;
      _messages.clear();
      _hasMore = true;
      _loadInitial();
      _loadAllowedStudents();
      _subscribe();
    } else {
      _view = widget.view;
    }
  }

  @override
  void dispose() {
    _roomSub?.cancel();
    _meSub?.cancel();
    _moderationSub?.cancel();
    _clock?.cancel();
    _scroll.dispose();
    _input.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  Future<void> _subscribe() async {
    await _roomSub?.cancel();
    await _meSub?.cancel();
    await _moderationSub?.cancel();

    _roomSub = client.stream
        .watchRoom(_view.room.id!)
        .listen(_onRoomEvent, onError: _onStreamError);
    _meSub = client.stream.watchMe().listen(_onMeEvent);
    if (_canModerate) {
      _moderationSub = client.stream
          .watchModeration(_view.room.id!)
          .listen(_onModerationEvent);
    }
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final rows = await client.message.history(_view.room.id!, null, 50);
      rows.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      _messages
        ..clear()
        ..addAll(rows);
      _hasMore = rows.length >= 50;
      await _markRead();
    } catch (error) {
      _loadError = describeError(error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadAllowedStudents() async {
    if (!_canModerate) return;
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
    } catch (_) {
      // The permission badge is optional; the chat itself stays usable.
    }
  }

  Future<void> _selectRoom(RoomView view) async {
    if (view.room.id == _view.room.id) return;
    setState(() {
      _view = view;
      _messages.clear();
      _hasMore = true;
    });
    await _loadInitial();
    await _loadAllowedStudents();
    await _subscribe();
  }

  Future<void> _loadOlder() async {
    if (_loadingMore || !_hasMore || _messages.isEmpty) return;
    setState(() => _loadingMore = true);
    try {
      final oldest = _messages.first.createdAt;
      final rows = await client.message.history(
        _view.room.id!,
        oldest,
        50,
      );
      rows.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      final existing = _messages.map((m) => m.id).toSet();
      final older = rows.where((m) => !existing.contains(m.id)).toList();
      _messages.insertAll(0, older);
      _hasMore = rows.length >= 50;
    } catch (error) {
      if (mounted) {
        _showSnack(describeError(error));
      }
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 160) {
      _loadOlder();
    }
  }

  Future<void> _markRead() async {
    try {
      await client.message.markRead(_view.room.id!, DateTime.now().toUtc());
    } catch (_) {
      // Reading is best effort; a failure must not block the screen.
    }
  }

  void _onRoomEvent(ChatEvent event) {
    if (!mounted) return;
    switch (event.kind) {
      case ChatEventKind.messageNew:
      case ChatEventKind.messageApproved:
      case ChatEventKind.systemNotice:
        final message = event.message;
        if (message != null) {
          _upsert(message);
          _markRead();
        }
      case ChatEventKind.messageRemoved:
        final message = event.message;
        if (message?.id != null) {
          if (_canModerate &&
              (message!.status == MessageStatus.pending ||
                  message.status == MessageStatus.hidden)) {
            // A student lost today's permission; staff still sees the message.
            _upsert(message);
          } else {
            setState(() => _messages.removeWhere((m) => m.id == message!.id));
          }
        }
      case ChatEventKind.roomCleared:
        setState(() => _messages.clear());
        _showSnack('تم حذف جميع رسائل الغرفة.');
      case ChatEventKind.availabilityChanged:
        setState(() {
          _view = _view.copyWith(
            isChatEnabled: event.isOpen ?? _view.isChatEnabled,
            room: _view.room.copyWith(
              isOpen: event.isOpen ?? _view.room.isOpen,
            ),
          );
        });
        if (event.text != null) _showSnack(event.text!);
      case ChatEventKind.pendingNew:
      case ChatEventKind.queueCountChanged:
      case ChatEventKind.memberStatusChanged:
        break;
    }
  }

  void _onModerationEvent(ChatEvent event) {
    if (!mounted) return;
    switch (event.kind) {
      case ChatEventKind.pendingNew:
      case ChatEventKind.queueCountChanged:
        setState(() => _pendingCount = event.count ?? _pendingCount);
      case ChatEventKind.systemNotice:
        if (event.text != null) _showSnack(event.text!);
      default:
        break;
    }
  }

  void _onMeEvent(ChatEvent event) {
    if (!mounted) return;
    if (event.kind == ChatEventKind.memberStatusChanged) {
      final member = _view.member;
      setState(() {
        if (member != null) {
          _view = _view.copyWith(
            member: member.copyWith(
              status: event.memberStatus ?? member.status,
              frozenUntil: event.frozenUntil,
            ),
          );
        }
        _removed = event.memberStatus == MemberStatus.removed;
      });
      if (event.text != null) _showSnack(event.text!);
      if (event.memberStatus == MemberStatus.removed) {
        appState.refresh();
      }
    }
  }

  void _onStreamError(Object error) {
    if (!mounted) return;
    setState(() => _loadError = describeError(error));
  }

  void _upsert(ChatMessage message) {
    final index = _messages.indexWhere((m) => m.id == message.id);
    setState(() {
      if (index >= 0) {
        _messages[index] = message;
      } else {
        _messages.add(message);
        _messages.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      }
    });
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      final message = await client.message.send(_view.room.id!, text);
      _input.clear();
      _upsert(message);
      _inputFocus.requestFocus();
    } catch (error) {
      _showSnack(describeError(error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _approve(ChatMessage message) async {
    try {
      final updated = await client.moderation.approve(message.id!);
      _upsert(updated);
      _showSnack('تمت الموافقة على الرسالة وأصبحت ظاهرة للجميع.');
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  /// Called when a teacher/supervisor taps the sender name.
  Future<void> _toggleStudentVisibility(ChatMessage message) async {
    final allowed = _allowedStudentIds.contains(message.senderId);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('رسائل ${message.senderName}'),
        content: Text(
          allowed
              ? 'إيقاف إظهار رسائل هذا الطالب في الغرفة؟ سيعود الإعداد للافتراضي الآن.'
              : 'السماح بإظهار رسائل هذا الطالب في الغرفة اليوم فقط؟ '
                    'يعود الإعداد تلقائياً إلى الإخفاء في اليوم التالي.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(allowed ? 'إيقاف' : 'سماح اليوم'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await client.moderation.setStudentMessagesVisible(
        _view.room.id!,
        message.senderId,
        !allowed,
      );
      await _loadAllowedStudents();
      await _loadInitial();
      _showSnack(
        allowed
            ? 'تم إيقاف إظهار رسائل الطالب.'
            : 'ستظهر رسائل الطالب في الغرفة حتى نهاية اليوم فقط.',
      );
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _deleteOwn(ChatMessage message) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف الرسالة'),
        content: const Text('سيتم حذف رسالتك نهائياً. هل تريد المتابعة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await client.message.deleteOwn(message.id!);
      setState(() => _messages.removeWhere((m) => m.id == message.id));
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _hide(ChatMessage message) async {
    try {
      await client.moderation.hide(message.id!, null);
      setState(() => _messages.removeWhere((m) => m.id == message.id));
    } catch (error) {
      _showSnack(describeError(error));
    }
  }

  Future<void> _openManagement() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoomManagementScreen(view: _view),
      ),
    );
    await appState.refresh();
    if (!mounted) return;
    final refreshed = appState.rooms.where(
      (view) => view.room.id == _view.room.id,
    );
    if (refreshed.isNotEmpty) setState(() => _view = refreshed.first);
  }

  Future<void> _openAdmin() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AdminScreen()),
    );
    await appState.refresh();
  }

  Future<void> _openProfile() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );
  }

  Future<void> _openRoster() async {
    await showDialog<void>(
      context: context,
      builder: (_) => RoomRosterDialog(view: _view),
    );
  }

  void _showSnack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 4)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              tooltip: 'أعضاء الغرفة',
              onPressed: _openRoster,
              icon: const Icon(Icons.manage_accounts_outlined),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _view.room.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _isAnnouncements
                        ? '$appName — يقرأها الجميع'
                        : '$appName · العام الدراسي ${_view.room.academicYear}',
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          if (_canModerate)
            IconButton(
              tooltip: 'قائمة المراجعة',
              onPressed: _openManagement,
              icon: Badge(
                isLabelVisible: _pendingCount > 0,
                label: Text('$_pendingCount'),
                child: const Icon(Icons.shield_outlined),
              ),
            ),
          if (appState.isSupervisor)
            IconButton(
              tooltip: 'لوحة الإدارة',
              onPressed: _openAdmin,
              icon: const Icon(Icons.settings_outlined),
            ),
          if (appState.isSupervisor && appState.classRooms.length > 1)
            PopupMenuButton<UuidValue>(
              tooltip: 'اختر غرفة صف',
              icon: const Icon(Icons.meeting_room_outlined),
              onSelected: (id) {
                final view = appState.classRooms.firstWhere(
                  (item) => item.room.id == id,
                  orElse: () => _view,
                );
                _selectRoom(view);
              },
              itemBuilder: (context) => [
                for (final view in appState.classRooms)
                  PopupMenuItem<UuidValue>(
                    value: view.room.id,
                    child: Text(
                      view.room.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          IconButton(
            tooltip: 'البيانات الشخصية',
            onPressed: _openProfile,
            icon: const Icon(Icons.person_outline_rounded),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              switch (value) {
                case 'refresh':
                  await appState.refresh();
                  await _loadInitial();
                case 'signout':
                  await appState.signOut();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'refresh',
                child: Text('تحديث'),
              ),
              PopupMenuItem(
                value: 'signout',
                child: Text('تسجيل الخروج'),
              ),
            ],
          ),
          const AppLogo(),
        ],
      ),
      body: Column(
        children: [
          if (!_isAnnouncements) _availabilityBanner(colors),
          Expanded(child: _messageList(colors)),
          _composer(colors),
        ],
      ),
    );
  }

  Widget _availabilityBanner(ColorScheme colors) {
    String? text;
    IconData icon = Icons.info_outline_rounded;
    Color background = colors.surfaceContainerHighest;
    Color foreground = colors.onSurfaceVariant;

    if (_removed) {
      text = 'تمت إزالتك من هذه الغرفة. لا يمكنك القراءة أو الكتابة.';
      icon = Icons.block_rounded;
      background = colors.errorContainer;
      foreground = colors.onErrorContainer;
    } else if (_isFrozen) {
      final until = _view.member?.frozenUntil;
      text = until == null
          ? 'تم تجميدك مؤقتاً ولا يمكنك الإرسال.'
          : 'تم تجميدك حتى ${formatTime(until)} — ${remainingTime(until)}';
      icon = Icons.ac_unit_rounded;
      background = colors.tertiaryContainer;
      foreground = colors.onTertiaryContainer;
    } else if (!_chatOpen) {
      text = _view.room.isOpen
          ? 'الدردشة مغلقة من الإدارة. يمكنك القراءة فقط.'
          : 'الغرفة مغلقة حالياً. يمكنك القراءة فقط.';
      icon = Icons.lock_outline_rounded;
      background = colors.secondaryContainer;
      foreground = colors.onSecondaryContainer;
    }

    if (text == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: foreground, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageList(ColorScheme colors) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadError != null && _messages.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off_rounded, size: 48, color: colors.error),
              const SizedBox(height: 12),
              Text(_loadError!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: _loadInitial,
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }
    if (_messages.isEmpty) {
      return Center(
        child: Text(
          'لا توجد رسائل بعد. ابدأ الحديث.',
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
      );
    }

    final count = _messages.length + (_loadingMore ? 1 : 0);
    return ListView.builder(
      controller: _scroll,
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      itemCount: count,
      itemBuilder: (context, index) {
        if (_loadingMore && index == count - 1) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final message = _messages[_messages.length - 1 - index];
        return _messageBubble(message, colors);
      },
    );
  }

  Widget _messageBubble(ChatMessage message, ColorScheme colors) {
    if (message.type == MessageType.system) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              message.content,
              style: TextStyle(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    }

    final mine = _isMine(message);
    final pending = message.status == MessageStatus.pending;
    final hidden = message.status == MessageStatus.hidden;
    final studentSender = message.senderRole == AppRole.student;
    final subject = (message.subjectName ?? '').trim();
    final allowedToday =
        pending &&
        !mine &&
        !_canModerate &&
        _allowedStudentIds.contains(message.senderId);

    return Align(
      alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        decoration: BoxDecoration(
          color: mine ? colors.primaryContainer : colors.surfaceContainerHigh,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(mine ? 4 : 16),
            bottomRight: Radius.circular(mine ? 16 : 4),
          ),
          border: pending
              ? Border.all(color: colors.outline, style: BorderStyle.solid)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!mine)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: () {
                  final canToggleStudent = _canModerate && studentSender;
                  final nameRow = Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.senderName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                          decoration: canToggleStudent
                              ? TextDecoration.underline
                              : null,
                        ),
                      ),
                      if (subject.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            subject,
                            style: TextStyle(
                              fontSize: 10,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                      if (canToggleStudent) ...[
                        const SizedBox(width: 4),
                        Icon(
                          _allowedStudentIds.contains(message.senderId)
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_outlined,
                          size: 13,
                          color: colors.primary,
                        ),
                      ],
                    ],
                  );
                  return canToggleStudent
                      ? InkWell(
                          onTap: () => _toggleStudentVisibility(message),
                          borderRadius: BorderRadius.circular(4),
                          child: nameRow,
                        )
                      : nameRow;
                }(),
              ),
            Text(
              message.content,
              style: TextStyle(
                fontSize: 15,
                color: mine ? colors.onPrimaryContainer : colors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (pending || hidden) ...[
                  Icon(
                    hidden
                        ? Icons.visibility_off_outlined
                        : allowedToday
                        ? Icons.today_outlined
                        : Icons.schedule_rounded,
                    size: 12,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    hidden
                        ? 'مخفية'
                        : allowedToday
                        ? 'مسموح اليوم'
                        : 'بانتظار الموافقة',
                    style: TextStyle(
                      fontSize: 11,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  formatTime(message.createdAt),
                  style: TextStyle(
                    fontSize: 10,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (_canModerate && pending && !mine) ...[
                  const SizedBox(width: 2),
                  IconButton(
                    tooltip: 'موافقة وإظهار للجميع',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 24,
                      minHeight: 24,
                    ),
                    iconSize: 18,
                    onPressed: () => _approve(message),
                    icon: Icon(
                      Icons.check_circle_outline_rounded,
                      color: colors.primary,
                    ),
                  ),
                ],
                if (mine || _canModerate) ...[
                  const SizedBox(width: 4),
                  PopupMenuButton<String>(
                    padding: EdgeInsets.zero,
                    iconSize: 16,
                    tooltip: 'خيارات',
                    onSelected: (value) {
                      if (value == 'delete') _deleteOwn(message);
                      if (value == 'hide') _hide(message);
                    },
                    itemBuilder: (context) => [
                      if (mine && message.status != MessageStatus.deleted)
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('حذف رسالتي'),
                        ),
                      if (_canModerate && !mine)
                        const PopupMenuItem(
                          value: 'hide',
                          child: Text('إخفاء الرسالة'),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _composer(ColorScheme colors) {
    if (_removed) {
      return const SizedBox.shrink();
    }

    if (!_canPostHere) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        color: colors.surfaceContainerHighest,
        child: Text(
          'النشر في غرفة الإعلانات متاح للمشرف والمدير فقط.',
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
      );
    }

    final enabled = _chatOpen && !_isFrozen;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _input,
                focusNode: _inputFocus,
                enabled: enabled && !_sending,
                minLines: 1,
                maxLines: 5,
                maxLength: 1000,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  hintText: enabled
                      ? 'اكتب رسالة...'
                      : (_isFrozen
                            ? 'لا يمكنك الإرسال أثناء التجميد'
                            : 'الدردشة مغلقة'),
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: enabled && !_sending ? _send : null,
              icon: _sending
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
