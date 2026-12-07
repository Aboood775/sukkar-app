import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/locale_provider.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 120),
        children: [
          Text(l10n.navProfile, style: theme.textTheme.displaySmall?.copyWith(fontSize: 30)),
          const SizedBox(height: 18),
          _SettingCard(
            icon: Icons.dark_mode_outlined,
            title: l10n.appearance,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final (mode, label) in [
                  (ThemeMode.system, l10n.themeSystem),
                  (ThemeMode.light, l10n.themeLight),
                  (ThemeMode.dark, l10n.themeDark),
                ])
                  PillChip(
                    label: label,
                    selected: themeMode == mode,
                    onTap: () => ref.read(appThemeModeProvider.notifier).change(mode),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _SettingCard(
            icon: Icons.language_rounded,
            title: l10n.language,
            child: Wrap(
              spacing: 6,
              children: [
                for (final (code, label) in [('ar', l10n.languageArabic), ('en', l10n.languageEnglish)])
                  PillChip(
                    label: label,
                    selected: locale.languageCode == code,
                    onTap: () => ref.read(appLocaleProvider.notifier).change(Locale(code)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Center(
            child: Text(l10n.conceptNote, style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
          ),
        ],
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  const _SettingCard({required this.icon, required this.title, required this.child});

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(color: t.brandSoft, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 18, color: t.brand),
              ),
              const SizedBox(width: 10),
              Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
