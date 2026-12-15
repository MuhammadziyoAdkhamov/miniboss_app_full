import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/auth_controller.dart';
import '../../core/network/api_failure.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/form_panel.dart';

/// 1. Kirish: Login*, Parol* (ko'rsatish tugmasi bilan), "Kirish".
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _login = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _login.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading || !_formKey.currentState!.validate()) return;
    final l10n = context.l10n;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .login(_login.text, _password.text);
    } on UnauthorizedFailure {
      if (mounted) setState(() => _error = l10n.errorInvalidCredentials);
    } on ApiFailure catch (f) {
      if (mounted) setState(() => _error = failureText(l10n, f));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final wide = Breakpoints.isWide(context);
    final form = AutofillGroup(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.loginWelcome, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              l10n.loginPrompt,
              style: const TextStyle(fontSize: 16, color: AppColors.ink2),
            ),
            const SizedBox(height: 24),
            TextInput(
              controller: _login,
              label: l10n.phoneNumber,
              required: true,
              autofocus: true,
              prefixIcon: Icons.phone_iphone_rounded,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                l10n.phoneHint,
                style: const TextStyle(fontSize: 16, color: AppColors.ink2),
              ),
            ),
            const SizedBox(height: 14),
            TextInput(
              controller: _password,
              label: l10n.password,
              required: true,
              obscure: _obscure,
              prefixIcon: Icons.lock_outline_rounded,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => _submit(),
              suffix: IconButton(
                tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 14),
              Semantics(
                liveRegion: true,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.dangerSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline_rounded, color: AppColors.danger),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            color: AppColors.danger,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 22),
            SaveButton(
              label: l10n.signIn,
              loading: _loading,
              onPressed: _submit,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.loginHelp,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: AppColors.ink2, height: 1.35),
            ),
          ],
        ),
      ),
    );
    final brand = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const BrandMark(size: 76),
        const SizedBox(height: 18),
        const Text(
          'MINIBOSS',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.loginSubtitle,
          style: const TextStyle(fontSize: 16, color: Color(0xFFB9C7E6)),
        ),
      ],
    );
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -1.1),
            radius: 1.3,
            colors: [Color(0xFF2452B0), AppColors.navy2, AppColors.navy],
            stops: [0, 0.35, 1],
          ),
        ),
        child: wide
            ? SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        brand,
                        const SizedBox(height: 32),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: const [
                                BoxShadow(color: Color(0x66000000), blurRadius: 40, offset: Offset(0, 20)),
                              ],
                            ),
                            child: form,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : LayoutBuilder(
                builder: (context, c) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: c.maxHeight),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: SafeArea(
                              bottom: false,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 28),
                                  child: brand,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.fromLTRB(
                              24,
                              28,
                              24,
                              20 + MediaQuery.paddingOf(context).bottom,
                            ),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                            ),
                            child: form,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

/// Saqlangan token tekshirilayotganda.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.navy,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BrandMark(size: 76),
            SizedBox(height: 28),
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

/// Topilmagan sahifa.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, required this.onHome});

  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 64),
            const SizedBox(height: 12),
            Text(l10n.pageNotFound, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            FilledButton(onPressed: onHome, child: Text(l10n.goHome)),
          ],
        ),
      ),
    );
  }
}
