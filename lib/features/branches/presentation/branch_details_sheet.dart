import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/geo.dart';
import 'branches_screen.dart';

/// Branch details with call / directions; the main button pops the branch
/// (to order from it, or to pick it at checkout).
class BranchDetailsSheet extends StatelessWidget {
  const BranchDetailsSheet({super.key, required this.nearby, this.pickMode = false});

  final NearbyBranch nearby;
  final bool pickMode;

  static Uri directionsUri(double lat, double lng) =>
      Uri.https('www.google.com', '/maps/dir/', {'api': '1', 'destination': '$lat,$lng'});

  Future<void> _launch(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).couldNotOpen;
    var ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      ok = false;
    }
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final branch = nearby.branch;
    final open = branch.isOpenAt(DateTime.now());
    final phone = branch.phone;

    return Material(
      color: t.pop,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: t.bd2, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const IconSquare(icon: Icons.storefront_rounded, size: 48),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.pick(branch.nameAr, branch.nameEn),
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(context.pick(branch.cityAr, branch.cityEn),
                            style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
                      ],
                    ),
                  ),
                  if (nearby.km case final km?)
                    BranchBadge(label: l10n.distanceKm(formatKm(km)), color: t.brand, background: t.brandSoft),
                ],
              ),
              const SizedBox(height: 16),
              _Line(icon: Icons.place_outlined, text: branch.address),
              if (branch.openingHours case final hours?)
                _Line(
                  icon: Icons.schedule_rounded,
                  text: '${l10n.openingHours}: ',
                  ltr: hours.replaceAll('-', ' – '),
                  trailing: open == null
                      ? null
                      : BranchBadge(
                          label: open ? l10n.openNow : l10n.closedNow,
                          color: open ? t.ok : t.error,
                          background: open ? t.okSoft : t.error.withValues(alpha: .1),
                        ),
                ),
              if (phone != null) _Line(icon: Icons.call_outlined, text: '', ltr: phone),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (phone != null) ...[
                    Expanded(
                      child: PillButton(
                        variant: PillVariant.neutral,
                        icon: Icons.call_rounded,
                        label: l10n.callBranch,
                        onPressed: () => _launch(context, Uri(scheme: 'tel', path: phone.replaceAll(' ', ''))),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: PillButton(
                      variant: PillVariant.neutral,
                      icon: Icons.directions_rounded,
                      label: l10n.directions,
                      onPressed: () => _launch(context, directionsUri(branch.lat, branch.lng)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              PillButton(
                big: true,
                expand: true,
                icon: pickMode ? Icons.check_rounded : Icons.shopping_bag_outlined,
                label: pickMode ? l10n.pickThisBranch : l10n.orderFromBranch,
                onPressed: () => context.pop(branch),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Left-to-right isolate (U+2066) / pop isolate (U+2069), so times and
/// phone numbers read correctly inside Arabic text.
final _lri = String.fromCharCode(0x2066);
final _pdi = String.fromCharCode(0x2069);

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text, this.ltr, this.trailing});

  final IconData icon;
  final String text;

  /// Part shown left-to-right (times, phone numbers).
  final String? ltr;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 19, color: t.t3),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(children: [
                TextSpan(text: text),
                if (ltr != null) TextSpan(text: '$_lri$ltr$_pdi'),
              ]),
              style: style,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
