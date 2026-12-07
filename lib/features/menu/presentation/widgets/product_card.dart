import 'package:material_ui/material_ui.dart';

import '../../../../app/theme.dart';
import '../../../../core/utils/localized.dart';
import '../../../../core/utils/price_format.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/glass.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities.dart';

/// Glass product card: inset photo, name, price and a round add button.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap, this.width, this.heroTag});

  final Product product;
  final VoidCallback onTap;
  final double? width;

  /// When set, the photo flies into the product page.
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final price = formatPrice(l10n, product.price);

    return SizedBox(
      width: width,
      child: GlassCard(
        radius: 22,
        padding: const EdgeInsets.all(6),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (heroTag != null)
                    Hero(
                      tag: heroTag!,
                      child: AppNetworkImage(path: product.imageUrl, borderRadius: BorderRadius.circular(17)),
                    )
                  else
                    AppNetworkImage(path: product.imageUrl, borderRadius: BorderRadius.circular(17)),
                  if (product.isFeatured && product.isAvailable)
                    PositionedDirectional(top: 8, start: 8, child: _PhotoBadge(label: l10n.featuredTitle)),
                  if (!product.isAvailable)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(17),
                      child: ColoredBox(
                        color: Colors.black.withValues(alpha: .45),
                        child: Center(
                          child: Text(l10n.unavailable, style: theme.textTheme.labelLarge?.copyWith(color: Colors.white)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 8, 6, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.pick(product.nameAr, product.nameEn),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600, fontSize: 14.5),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.hasOptions ? l10n.priceFrom(price) : price,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(color: t.t2, fontSize: 13),
                        ),
                      ),
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(color: t.tx, shape: BoxShape.circle),
                        child: Icon(Icons.add, size: 18, color: t.bg),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoBadge extends StatelessWidget {
  const _PhotoBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: .88), borderRadius: BorderRadius.circular(99)),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xFF1B1012), fontWeight: FontWeight.w600),
      ),
    );
  }
}
