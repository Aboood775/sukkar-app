import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/errors/error_message.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/auth.dart';
import 'auth_providers.dart';

/// Email sign in / sign up. The router sends people here from screens that
/// need an account and takes them back once they're signed in.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key, this.from});

  /// Where to continue once signed in (e.g. `/checkout`).
  final String? from;

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();

  AuthMode _mode = AuthMode.signIn;
  bool _showErrors = false;
  bool _obscure = true;

  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void dispose() {
    for (final c in [_email, _password, _name, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _emailError(AppLocalizations l10n) =>
      _emailPattern.hasMatch(_email.text.trim()) ? null : l10n.errorEmailInvalid;

  String? _passwordError(AppLocalizations l10n) => _password.text.length >= 6 ? null : l10n.errorPasswordShort;

  String? _nameError(AppLocalizations l10n) =>
      _mode == AuthMode.signUp && _name.text.trim().isEmpty ? l10n.errorNameRequired : null;

  void _setMode(AuthMode mode) {
    ref.read(authControllerProvider.notifier).reset();
    setState(() {
      _mode = mode;
      _showErrors = false;
    });
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (_emailError(l10n) != null || _passwordError(l10n) != null || _nameError(l10n) != null) {
      setState(() => _showErrors = true);
      return;
    }
    FocusScope.of(context).unfocus();
    final controller = ref.read(authControllerProvider.notifier);
    if (_mode == AuthMode.signIn) {
      await controller.signIn(email: _email.text, password: _password.text);
    } else {
      await controller.signUp(
        email: _email.text,
        password: _password.text,
        fullName: _name.text,
        phone: _phone.text,
      );
    }
  }

  Future<void> _resend() async {
    final ok = await ref.read(authControllerProvider.notifier).resend(_email.text);
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).linkResent)));
    }
  }

  /// Signed in (by the form, or by the email link opening the app): carry on
  /// to where the person was heading.
  void _continue() {
    final from = widget.from;
    if (from == null || !from.startsWith('/') || AppRoutes.isTab(from)) {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(from ?? AppRoutes.profile);
      }
    } else {
      context.pushReplacement(from);
    }
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    ref.listen(isSignedInProvider, (was, now) {
      if (now && !(was ?? false)) _continue();
    });
    final status = ref.watch(authControllerProvider);
    final busy = status.isLoading;
    final waitingForLink = status.value == SignUpResult.confirmationSent;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
                child: Row(
                  children: [
                    RoundIconButton(icon: Icons.arrow_back_rounded, tooltip: l10n.back, onPressed: _close),
                  ],
                ),
              ),
              Expanded(
                child: waitingForLink
                    ? _ConfirmationSent(
                        email: _email.text.trim(),
                        busy: busy,
                        onResend: _resend,
                        onSignIn: () => _setMode(AuthMode.signIn),
                      )
                    : AutofillGroup(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                          children: [
                            Text(l10n.authWelcome, style: theme.textTheme.displaySmall?.copyWith(fontSize: 30)),
                            const SizedBox(height: 6),
                            Text(l10n.authSubtitle, style: theme.textTheme.bodyLarge?.copyWith(color: t.t2)),
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final (mode, label) in [
                                  (AuthMode.signIn, l10n.signIn),
                                  (AuthMode.signUp, l10n.signUp),
                                ])
                                  PillChip(label: label, selected: _mode == mode, onTap: () => _setMode(mode)),
                              ],
                            ),
                            if (_mode == AuthMode.signUp) ...[
                              FieldLabel(text: l10n.fullName),
                              GlassTextField(
                                controller: _name,
                                icon: Icons.person_outline_rounded,
                                hint: l10n.fullName,
                                textInputAction: TextInputAction.next,
                                autofillHints: const [AutofillHints.name],
                                onChanged: (_) => _showErrors ? setState(() {}) : null,
                                error: _showErrors ? _nameError(l10n) : null,
                              ),
                            ],
                            FieldLabel(text: l10n.email),
                            GlassTextField(
                              controller: _email,
                              icon: Icons.alternate_email_rounded,
                              hint: 'name@example.com',
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              textDirection: TextDirection.ltr,
                              autofillHints: const [AutofillHints.email],
                              onChanged: (_) => _showErrors ? setState(() {}) : null,
                              error: _showErrors ? _emailError(l10n) : null,
                            ),
                            FieldLabel(text: l10n.password),
                            GlassTextField(
                              controller: _password,
                              icon: Icons.lock_outline_rounded,
                              hint: '••••••',
                              obscureText: _obscure,
                              textDirection: TextDirection.ltr,
                              textInputAction:
                                  _mode == AuthMode.signUp ? TextInputAction.next : TextInputAction.done,
                              autofillHints: [
                                _mode == AuthMode.signUp ? AutofillHints.newPassword : AutofillHints.password,
                              ],
                              onSubmitted: (_) => _mode == AuthMode.signIn ? _submit() : null,
                              onChanged: (_) => _showErrors ? setState(() {}) : null,
                              error: _showErrors ? _passwordError(l10n) : null,
                              suffix: IconButton(
                                tooltip: l10n.showPassword,
                                icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                    color: t.t3),
                                onPressed: () => setState(() => _obscure = !_obscure),
                              ),
                            ),
                            if (_mode == AuthMode.signUp) ...[
                              FieldLabel(text: l10n.phoneOptional),
                              GlassTextField(
                                controller: _phone,
                                icon: Icons.phone_outlined,
                                hint: '01xxxxxxxxx',
                                keyboardType: TextInputType.phone,
                                textDirection: TextDirection.ltr,
                                textInputAction: TextInputAction.done,
                                autofillHints: const [AutofillHints.telephoneNumber],
                                onSubmitted: (_) => _submit(),
                              ),
                            ],
                            if (status case AsyncError(:final error)) ...[
                              const SizedBox(height: 14),
                              _ErrorBanner(message: _authErrorText(l10n, error)),
                            ],
                          ],
                        ),
                      ),
              ),
              if (!waitingForLink)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                  child: PillButton(
                    big: true,
                    expand: true,
                    label: _mode == AuthMode.signIn ? l10n.signIn : l10n.createAccount,
                    icon: busy ? null : Icons.arrow_forward_rounded,
                    onPressed: busy ? null : _submit,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

String _authErrorText(AppLocalizations l10n, Object error) => switch (error) {
      AuthFailureException(:final failure) => switch (failure) {
          AuthFailure.invalidCredentials => l10n.authErrorInvalidCredentials,
          AuthFailure.emailNotConfirmed => l10n.authErrorEmailNotConfirmed,
          AuthFailure.emailTaken => l10n.authErrorEmailTaken,
          AuthFailure.weakPassword => l10n.authErrorWeakPassword,
          AuthFailure.invalidEmail => l10n.authErrorInvalidEmail,
          AuthFailure.rateLimited => l10n.authErrorRateLimited,
          AuthFailure.network => l10n.errorNetwork,
          AuthFailure.unknown => l10n.errorGeneric,
        },
      _ => errorMessage(l10n, error),
    };

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return GlassCard(
      radius: 20,
      borderColor: t.error,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: t.error),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: t.error))),
        ],
      ),
    );
  }
}

class _ConfirmationSent extends ConsumerWidget {
  const _ConfirmationSent({
    required this.email,
    required this.busy,
    required this.onResend,
    required this.onSignIn,
  });

  final String email;
  final bool busy;
  final VoidCallback onResend;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: 104,
            height: 104,
            decoration: BoxDecoration(
              color: t.brandSoft,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: t.brandSoft, spreadRadius: 14)],
            ),
            child: Icon(Icons.mark_email_unread_outlined, size: 52, color: t.brand),
          ),
          const SizedBox(height: 28),
          Text(l10n.confirmEmailTitle, style: theme.textTheme.displaySmall?.copyWith(fontSize: 28)),
          const SizedBox(height: 8),
          Text(
            l10n.confirmEmailBody(email),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(color: t.t2),
          ),
          const Spacer(flex: 2),
          PillButton(
            big: true,
            expand: true,
            label: l10n.haveAccountSignIn,
            icon: Icons.login_rounded,
            onPressed: onSignIn,
          ),
          const SizedBox(height: 10),
          PillButton(
            expand: true,
            variant: PillVariant.neutral,
            label: l10n.resendLink,
            icon: Icons.refresh_rounded,
            onPressed: busy ? null : onResend,
          ),
        ],
      ),
    );
  }
}
