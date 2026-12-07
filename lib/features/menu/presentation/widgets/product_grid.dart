import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../product/presentation/product_hero.dart';
import '../../domain/entities.dart';
import 'product_card.dart';

/// Two-column product grid as a sliver.
class ProductSliverGrid extends StatelessWidget {
  const ProductSliverGrid({super.key, required this.products, this.bottomPadding = 24, required this.heroScope});

  final List<Product> products;
  final double bottomPadding;

  /// Makes hero tags unique per screen (the same product can be on several).
  final String heroScope;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(18, 4, 18, bottomPadding),
      sliver: SliverGrid.builder(
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 240,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: .76,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          final hero = ProductHero(tag: '$heroScope-${product.id}', imageUrl: product.imageUrl);
          return ProductCard(
            product: product,
            heroTag: hero.tag,
            onTap: () => context.push(AppRoutes.product(product.id), extra: hero),
          );
        },
      ),
    );
  }
}
