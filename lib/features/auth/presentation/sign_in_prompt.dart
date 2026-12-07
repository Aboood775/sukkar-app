import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Card asking a signed-out person to sign in; returns them to [from].
class SignInPrompt extends StatelessWidget {
  const SignInPrompt({super.key, required this.body, required this.from});

  final String body;
  final String from;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    return GlassCard(
      glow: t.brandSoft,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: t.brandSoft, borderRadius: BorderRadius.circular(16)),
            child: Icon(Icons.person_outline_rounded, color: t.brand, size: 26),
          ),
          const SizedBox(height: 12),
          Text(l10n.signInToContinue, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(body, style: theme.textTheme.bodyMedium?.copyWith(color: t.t2)),
          const SizedBox(height: 16),
          PillButton(
            expand: true,
            icon: Icons.login_rounded,
            label: l10n.signIn,
            onPressed: () => context.push(AppRoutes.auth(from: from)),
          ),
        ],
      ),
    );
  }
}
