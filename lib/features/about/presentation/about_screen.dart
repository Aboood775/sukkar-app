import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/glass.dart';
import '../../../l10n/gen/app_localizations.dart';

part 'about_screen.g.dart';

/// "1.0.0 (1)" from the installed build.
@riverpod
Future<String> appVersion(Ref ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version} (${info.buildNumber})';
}

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final version = ref.watch(appVersionProvider).value;

    final features = [
      (Icons.menu_book_rounded, l10n.featureMenu),
      (Icons.auto_awesome, l10n.featureAssistant),
      (Icons.local_shipping_outlined, l10n.featureTracking),
      (Icons.storefront_outlined, l10n.featureBranches),
      (Icons.favorite_border_rounded, l10n.featureRecommendations),
    ];
    final credits = [
      (Icons.photo_outlined, l10n.creditPhotos),
      (Icons.map_outlined, l10n.creditMaps),
      (Icons.smart_toy_outlined, l10n.creditAi),
    ];

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: l10n.back,
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.profile),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                  children: [
                    Center(
                      child: Container(
                        width: 132,
                        height: 132,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: .12), blurRadius: 24, offset: const Offset(0, 10)),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: Image.asset('assets/images/sukkar_mark.png', fit: BoxFit.cover, semanticLabel: l10n.appTitle),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.appTitle, textAlign: TextAlign.center, style: theme.textTheme.displaySmall),
                    if (version != null)
                      Text(
                        l10n.appVersion(version),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: theme.textTheme.bodySmall?.copyWith(color: t.t3),
                      ),
                    const SizedBox(height: 10),
                    Text(l10n.aboutTagline,
                        textAlign: TextAlign.center, style: theme.textTheme.bodyLarge?.copyWith(color: t.t2)),
                    FieldLabel(text: l10n.aboutFeatures),
                    GlassCard(
                      child: Column(
                        children: [
                          for (var i = 0; i < features.length; i++) ...[
                            if (i > 0) Divider(height: 18, color: t.bd2),
                            _Line(icon: features[i].$1, text: features[i].$2),
                          ],
                        ],
                      ),
                    ),
                    FieldLabel(text: l10n.credits),
                    GlassCard(
                      child: Column(
                        children: [
                          for (var i = 0; i < credits.length; i++) ...[
                            if (i > 0) Divider(height: 18, color: t.bd2),
                            _Line(icon: credits[i].$1, text: credits[i].$2, muted: true),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_rounded, size: 16, color: t.accent2),
                        const SizedBox(width: 6),
                        Text(l10n.madeInEgypt, style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text, this.muted = false});

  final IconData icon;
  final String text;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Row(
      children: [
        IconSquare(icon: icon, size: 34),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: muted ? t.t2 : t.tx, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
