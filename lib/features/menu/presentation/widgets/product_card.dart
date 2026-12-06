import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/localized.dart';
import '../../../../core/utils/price_format.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities.dart';

/// Photo-first product card used in grids and horizontal lists.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap, this.width});

  final Product product;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final price = formatPrice(l10n, product.price);

    return SizedBox(
      width: width,
      child: Material(
        color: colors.surfaceContainerLowest,
        elevation: 1.5,
        shadowColor: colors.shadow.withValues(alpha: .25),
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppNetworkImage(path: product.imageUrl),
                    if (!product.isAvailable)
                      ColoredBox(
                        color: Colors.black.withValues(alpha: .45),
                        child: Center(
                          child: Text(
                            l10n.unavailable,
                            style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.pick(product.nameAr, product.nameEn),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.hasOptions ? l10n.priceFrom(price) : price,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Icon(Icons.add, size: 18, color: colors.onPrimary),
                        ),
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
