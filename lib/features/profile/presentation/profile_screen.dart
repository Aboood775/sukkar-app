import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/locale_provider.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../app/router.dart';
import '../../../app/shell_scaffold.dart';
import '../../../core/errors/error_message.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/profile.dart';
import 'profile_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, floatingNavClearance),
        children: [
          Text(l10n.navProfile, style: theme.textTheme.displaySmall?.copyWith(fontSize: 30)),
          const SizedBox(height: 18),
          const _AccountSection(),
          FieldLabel(text: l10n.settings),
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
          const SizedBox(height: 10),
          GlassCard(
            onTap: () => context.push(AppRoutes.about),
            child: Row(
              children: [
                const IconSquare(icon: Icons.info_outline_rounded, size: 30),
                const SizedBox(width: 10),
                Expanded(child: Text(l10n.aboutApp, style: theme.textTheme.titleMedium?.copyWith(fontSize: 15))),
                Icon(Icons.chevron_right_rounded, color: context.tokens.t3),
              ],
            ),
          ),
          ...[
            const SizedBox(height: 18),
            PillButton(
              expand: true,
              variant: PillVariant.danger,
              icon: Icons.logout_rounded,
              label: l10n.signOut,
              onPressed: () => _confirmSignOut(context, ref),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.signOutConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.signOut)),
        ],
      ),
    );
    if (ok ?? false) await ref.read(authControllerProvider.notifier).signOut();
  }
}

class _AccountSection extends ConsumerStatefulWidget {
  const _AccountSection();

  @override
  ConsumerState<_AccountSection> createState() => _AccountSectionState();
}

class _AccountSectionState extends ConsumerState<_AccountSection> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  String? _loadedFor;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  void _fill(Profile profile) {
    if (_loadedFor == profile.id) return;
    _loadedFor = profile.id;
    _name.text = profile.fullName ?? '';
    _phone.text = profile.phone ?? '';
    _address.text = profile.defaultAddress ?? '';
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    try {
      await ref
          .read(myProfileProvider.notifier)
          .save(fullName: _name.text, phone: _phone.text, defaultAddress: _address.text);
      messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(errorMessage(l10n, e))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final email = ref.watch(currentUserProvider)?.email ?? '';
    final profile = ref.watch(myProfileProvider);

    return AsyncValueView(
      value: profile,
      onRetry: () => ref.invalidate(myProfileProvider),
      data: (data) {
        if (data == null) return const SizedBox.shrink();
        _fill(data);
        final name = data.fullName?.trim() ?? '';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: t.brand,
                    child: Text(
                      name.isEmpty ? '؟' : name.characters.first,
                      style: theme.textTheme.titleLarge?.copyWith(color: t.onBrand, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name.isEmpty ? email : name,
                            maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium),
                        Text(email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: TextDirection.ltr,
                            style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FieldLabel(text: l10n.myInfo),
            GlassTextField(
              controller: _name,
              icon: Icons.person_outline_rounded,
              hint: l10n.fullName,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 10),
            GlassTextField(
              controller: _phone,
              icon: Icons.phone_outlined,
              hint: l10n.phone,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 10),
            GlassTextField(
              controller: _address,
              icon: Icons.home_outlined,
              hint: l10n.defaultAddress,
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            PillButton(
              expand: true,
              icon: Icons.check_rounded,
              label: l10n.save,
              onPressed: _saving ? null : _save,
            ),
          ],
        );
      },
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
