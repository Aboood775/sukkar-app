import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme.dart';
import '../../../../core/utils/localized.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/glass.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/offer.dart';

/// Offer as a Wakel "action card": warm glow, tag row, photo + title and an
/// "Order it now" pill.
class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer, this.onOpen});

  final Offer offer;

  /// Opens the offer. When null (e.g. on the offer screen itself) the card
  /// shows no button.
  final VoidCallback? onOpen;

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
        mainAxisSize: MainAxisSize.min,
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
                      maxLines: 1,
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
          if (onOpen != null) ...[
            const SizedBox(height: 12),
            PillButton(
              label: l10n.orderItNow,
              icon: Icons.bolt_rounded,
              variant: PillVariant.warm,
              onPressed: onOpen,
              expand: true,
            ),
          ],
        ],
      ),
    );
  }
}

/// Active offers as swipeable cards with a page indicator.
class OffersCarousel extends StatefulWidget {
  const OffersCarousel({super.key, required this.offers, required this.onOpen});

  final List<Offer> offers;
  final ValueChanged<Offer> onOpen;

  /// Fixed card height; the PageView needs one and every card has the same
  /// structure (tag, photo row, button).
  static const cardHeight = 196.0;

  @override
  State<OffersCarousel> createState() => _OffersCarouselState();
}

class _OffersCarouselState extends State<OffersCarousel> {
  final _controller = PageController(viewportFraction: .9);
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final offers = widget.offers;
    return Column(
      children: [
        SizedBox(
          height: OffersCarousel.cardHeight,
          child: PageView.builder(
            controller: _controller,
            padEnds: offers.length > 1,
            itemCount: offers.length,
            onPageChanged: (page) => setState(() => _page = page),
            itemBuilder: (context, index) => Padding(
              // Leave room for the card's soft shadow.
              padding: EdgeInsets.symmetric(horizontal: offers.length > 1 ? 5 : 18, vertical: 2),
              child: OfferCard(offer: offers[index], onOpen: () => widget.onOpen(offers[index])),
            ),
          ),
        ),
        if (offers.length > 1) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < offers.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 2.5),
                  width: i == _page ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == _page ? t.brand : t.t4,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
