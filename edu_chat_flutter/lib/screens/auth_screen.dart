import 'package:edu_chat_client/edu_chat_client.dart';
import 'package:flutter/material.dart';

import '../app/app_state.dart';
import '../app/brand.dart';
import '../app/error_messages.dart';
import 'staff_login_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this);

  final _loginForm = GlobalKey<FormState>();
  final _registerForm = GlobalKey<FormState>();

  final _loginEmail = TextEditingController();
  final _loginPassword = TextEditingController();

  final _name = TextEditingController();
  final _registerEmail = TextEditingController();
  final _registerPassword = TextEditingController();
  final _institute = TextEditingController();
  final _department = TextEditingController();
  final _region = TextEditingController();
  final _phone = TextEditingController();
  UuidValue? _selectedClass;

  bool _busy = false;
  bool _obscureLogin = true;
  bool _obscureRegister = true;

  @override
  void dispose() {
    _tabs.dispose();
    _loginEmail.dispose();
    _loginPassword.dispose();
    _name.dispose();
    _registerEmail.dispose();
    _registerPassword.dispose();
    _institute.dispose();
    _department.dispose();
    _region.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(describeError(error)),
          backgroundColor: Theme.of(context).colorScheme.errorContainer,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _login() async {
    if (!_loginForm.currentState!.validate()) return;
    await _run(
      () => appState.signIn(_loginEmail.text, _loginPassword.text),
    );
  }

  Future<void> _register() async {
    if (!_registerForm.currentState!.validate()) return;
    await _run(
      () => appState.register(
        fullName: _name.text,
        email: _registerEmail.text,
        password: _registerPassword.text,
        classRoomId: appState.needsAdmin ? null : _selectedClass,
        instituteName: _institute.text,
        departmentName: _department.text,
        regionName: _region.text,
        phoneNumber: _phone.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(appName),
        actions: const [AppLogo()],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      Icons.forum_rounded,
                      size: 42,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    appName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'دردشة صفية آمنة بإشراف المعلم',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                      child: Column(
                        children: [
                          TabBar(
                            controller: _tabs,
                            tabs: const [
                              Tab(text: 'تسجيل الدخول'),
                              Tab(text: 'حساب جديد'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 540,
                            child: TabBarView(
                              controller: _tabs,
                              children: [
                                _loginTab(context),
                                _registerTab(context),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const StaffLoginScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    label: const Text('دخول المدير والمشرف'),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'لإنشاء الصفوف وإضافة المعلمين والمشرفين',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginTab(BuildContext context) {
    return Form(
      key: _loginForm,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          TextFormField(
            controller: _loginEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'البريد الإلكتروني',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
            validator: (value) =>
                value == null || value.trim().isEmpty ? 'أدخل البريد' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _loginPassword,
            obscureText: _obscureLogin,
            onFieldSubmitted: (_) => _login(),
            decoration: InputDecoration(
              labelText: 'كلمة المرور',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscureLogin = !_obscureLogin),
                icon: Icon(
                  _obscureLogin
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'أدخل كلمة المرور' : null,
          ),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: _busy ? null : _login,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.login_rounded),
            label: const Text('دخول'),
          ),
        ],
      ),
    );
  }

  Widget _registerTab(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Form(
      key: _registerForm,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          TextFormField(
            controller: _name,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'الاسم الكامل',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
            validator: (value) =>
                value == null || value.trim().isEmpty ? 'أدخل اسمك' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _registerEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'البريد الإلكتروني',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
            validator: (value) {
              final text = value?.trim() ?? '';
              return text.contains('@') ? null : 'بريد غير صحيح';
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _registerPassword,
            obscureText: _obscureRegister,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: 'كلمة المرور (8 أحرف على الأقل)',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscureRegister = !_obscureRegister),
                icon: Icon(
                  _obscureRegister
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) =>
                (value?.length ?? 0) < 8 ? 'كلمة المرور قصيرة' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _institute,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'اسم المعهد',
              prefixIcon: Icon(Icons.account_balance_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _department,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'اسم الإدارة / الوحدة',
              prefixIcon: Icon(Icons.business_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _region,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'اسم المنطقة',
              prefixIcon: Icon(Icons.location_city_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'رقم التليفون (اختياري)',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 12),
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              if (appState.needsAdmin) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.admin_panel_settings_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'أول حساب في النظام يصبح مديراً، ثم ينشئ الصفوف من لوحة الإدارة.',
                          style: TextStyle(color: colors.onPrimaryContainer),
                        ),
                      ),
                    ],
                  ),
                );
              }
              final refresh = IconButton(
                tooltip: 'تحديث الصفوف',
                onPressed: _busy ? null : () => _run(appState.loadCatalog),
                icon: const Icon(Icons.refresh_rounded),
              );
              if (appState.availableClasses.isEmpty) {
                return InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'الصف',
                    helperText: 'لم تُنشأ صفوف بعد. انتظر المدير أو المشرف.',
                    prefixIcon: const Icon(Icons.school_outlined),
                    suffixIcon: refresh,
                  ),
                  child: const SizedBox(height: 24),
                );
              }
              return DropdownButtonFormField<UuidValue>(
                // ignore: deprecated_member_use
                value: _selectedClass,
                decoration: InputDecoration(
                  labelText: 'اختر الصف',
                  prefixIcon: const Icon(Icons.school_outlined),
                  suffixIcon: refresh,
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
                onChanged: (value) => setState(() => _selectedClass = value),
                validator: (value) =>
                    value == null ? 'اختر الصف الخاص بك' : null,
              );
            },
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _busy ? null : _register,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.person_add_alt_1_rounded),
            label: const Text('إنشاء الحساب'),
          ),
        ],
      ),
    );
  }
}
