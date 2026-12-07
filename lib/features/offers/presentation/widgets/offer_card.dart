import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme.dart';
import '../../../../core/utils/localized.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/glass.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/offer.dart';

/// Offer as a Wakel "action card": warm glow, tag row, photo + title, and
/// two pill buttons (Later / Order it now).
class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer, required this.onOpen, this.onLater});

  final Offer offer;
  final VoidCallback onOpen;
  final VoidCallback? onLater;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    // Western digits everywhere, matching prices (1,040 ج.م).
    final until = (DateFormat.MMMd(locale)..useNativeDigits = false).format(offer.endsAt.toLocal());
    final subtitle = context.pickOrNull(offer.subtitleAr, offer.subtitleEn);

    return GlassCard(
      glow: t.warmSoft,
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TagRow(
            icon: Icons.local_fire_department_rounded,
            label: l10n.offerTag,
            meta: l10n.offerUntil(until),
            tone: TagTone.warm,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              SizedBox.square(
                dimension: 64,
                child: AppNetworkImage(path: offer.imageUrl, borderRadius: BorderRadius.circular(16)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.pick(offer.titleAr, offer.titleEn),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(fontSize: 17, height: 1.4),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(color: t.t3),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (onLater != null) ...[
                Expanded(
                  flex: 4,
                  child: PillButton(label: l10n.later, variant: PillVariant.neutral, onPressed: onLater, expand: true),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                flex: 5,
                child: PillButton(
                  label: l10n.orderItNow,
                  icon: Icons.bolt_rounded,
                  variant: PillVariant.warm,
                  onPressed: onOpen,
                  expand: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
