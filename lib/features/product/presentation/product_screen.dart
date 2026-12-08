import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/section_header.dart';
import '../../menu/presentation/widgets/product_card.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../cart/presentation/cart_providers.dart';
import '../../cart/presentation/widgets/cart_widgets.dart';
import '../../menu/domain/entities.dart';
import '../domain/product_details.dart';
import 'product_hero.dart';
import 'product_providers.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key, required this.productId, this.hero});

  final String productId;

  /// Set when opened from a product card: its photo flies in.
  final ProductHero? hero;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final details = ref.watch(productDetailsProvider(productId));

    return Scaffold(
      body: switch (details) {
        AsyncData(value: final ProductDetails data) => _ProductBody(details: data, heroTag: hero?.tag),
        AsyncData() => _CenteredWithBack(
            child: MessageView(
              icon: Icons.search_off_rounded,
              title: l10n.productNotFound,
              actionLabel: l10n.backToMenu,
              actionIcon: Icons.menu_book_outlined,
              onAction: () => context.go(AppRoutes.menu),
            ),
          ),
        AsyncError(:final error) => _CenteredWithBack(
            child: ErrorView(error: error, onRetry: () => ref.invalidate(productDetailsProvider(productId))),
          ),
        _ when hero != null => _LoadingWithPhoto(hero: hero!),
        _ => const _CenteredWithBack(child: LoadingView()),
      },
    );
  }
}

class _CenteredWithBack extends StatelessWidget {
  const _CenteredWithBack({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: child),
            PositionedDirectional(
              top: 8,
              start: 14,
              child: RoundIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: AppLocalizations.of(context).back,
                onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.home),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductBody extends ConsumerWidget {
  const _ProductBody({required this.details, this.heroTag});

  final ProductDetails details;
  final String? heroTag;

  static const _heroHeight = 360.0;
  static const _sheetOverlap = 36.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final product = details.product;
    final selection = ref.watch(productSelectionProvider(product.id));
    final selectionNotifier = ref.read(productSelectionProvider(product.id).notifier);
    final description = context.pickOrNull(product.descriptionAr, product.descriptionEn);

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: _heroHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (heroTag != null)
                        Hero(tag: heroTag!, child: AppNetworkImage(path: product.imageUrl))
                      else
                        AppNetworkImage(path: product.imageUrl),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x55000000), Color(0x00000000)],
                            stops: [0, .35],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -_sheetOverlap),
                  child: Container(
                    decoration: BoxDecoration(
                      color: t.bg,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.isFeatured)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: TagRow(
                              icon: Icons.local_fire_department_rounded,
                              label: l10n.featuredTitle,
                              tone: TagTone.warm,
                            ),
                          ),
                        Text(context.pick(product.nameAr, product.nameEn), style: theme.textTheme.headlineSmall),
                        if (description != null) ...[
                          const SizedBox(height: 4),
                          Text(description, style: theme.textTheme.bodyMedium?.copyWith(color: t.t2)),
                        ],
                        if (!product.isAvailable) ...[
                          const SizedBox(height: 12),
                          TagRow(icon: Icons.block_rounded, label: l10n.unavailable, tone: TagTone.brand),
                        ],
                        if (details.options.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Expanded(child: Text(l10n.chooseOption, style: theme.textTheme.titleMedium?.copyWith(fontSize: 15))),
                              Text(l10n.priceChangesWithOption, style: theme.textTheme.bodySmall?.copyWith(fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _OptionGrid(
                            product: product,
                            options: details.options,
                            selected: selection.option,
                            onSelect: selectionNotifier.selectOption,
                          ),
                        ],
                        const SizedBox(height: 18),
                        const _InfoTiles(),
                      ],
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -_sheetOverlap),
                  child: _RelatedRow(productId: product.id, categoryId: product.categoryId),
                ),
              ],
            ),
          ),
        ),

        // Floating round buttons over the photo
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back_rounded,
                    solid: true,
                    tooltip: l10n.back,
                    onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.home),
                  ),
                  const Spacer(),
                  const CartButton(),
                ],
              ),
            ),
          ),
        ),

        // Bottom bar: glass quantity + gradient add button
        PositionedDirectional(
          start: 18,
          end: 18,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  _QuantityPill(
                    quantity: selection.quantity,
                    onIncrement: selectionNotifier.increment,
                    onDecrement: selectionNotifier.decrement,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PillButton(
                      big: true,
                      expand: true,
                      label: l10n.addToCart,
                      trailing: formatPrice(l10n, selection.total(product)),
                      onPressed: product.isAvailable
                          ? () {
                              ref.read(cartProvider.notifier).add(selection.toCartLine(product));
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.addedToCart),
                                    // With an action, snackbars stay until dismissed by default
                                    // and would cover the bottom buttons.
                                    persist: false,
                                    duration: const Duration(seconds: 3),
                                    action: SnackBarAction(
                                      label: l10n.viewCart,
                                      onPressed: () => context.push(AppRoutes.cart),
                                    ),
                                  ),
                                );
                            }
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OptionGrid extends StatelessWidget {
  const _OptionGrid({required this.product, required this.options, required this.selected, required this.onSelect});

  final Product product;
  final List<ProductOption> options;
  final ProductOption? selected;
  final ValueChanged<ProductOption> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      // Without this the grid adds the status/nav bar insets as blank space.
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 1.7,
      children: [
        for (final option in options)
          Builder(builder: (context) {
            final isSelected = option.id == selected?.id;
            return Semantics(
              selected: isSelected,
              button: true,
              child: Material(
                color: isSelected ? t.brandSoft : t.s1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: isSelected ? t.brand : t.bd, width: isSelected ? 1.5 : 1),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => onSelect(option),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.pick(option.nameAr, option.nameEn),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 13.5),
                        ),
                        Text(
                          formatPrice(l10n, product.price + option.priceDelta),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: isSelected ? t.brand : t.t3,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _QuantityPill extends StatelessWidget {
  const _QuantityPill({required this.quantity, required this.onIncrement, required this.onDecrement});

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: t.pop,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: t.bd),
        boxShadow: t.cardShadow.skip(1).toList(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: '+',
            onPressed: quantity < maxQuantity ? onIncrement : null,
            icon: const Icon(Icons.add_rounded),
          ),
          SizedBox(
            width: 20,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 17),
            ),
          ),
          IconButton(
            tooltip: '−',
            onPressed: quantity > 1 ? onDecrement : null,
            icon: const Icon(Icons.remove_rounded),
          ),
        ],
      ),
    );
  }
}

/// Three small reassurance tiles under the description.
class _InfoTiles extends StatelessWidget {
  const _InfoTiles();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final tiles = [
      (Icons.eco_outlined, l10n.freshDaily),
      (Icons.delivery_dining_outlined, l10n.deliveryOrPickup),
      (Icons.payments_outlined, l10n.cashPayment),
    ];
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GlassCard(
              radius: 18,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
              child: Column(
                children: [
                  Icon(tiles[i].$1, color: t.brand, size: 22),
                  const SizedBox(height: 6),
                  Text(
                    tiles[i].$2,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// "الأكثر طلباً": other popular products, mostly from the same category.
class _RelatedRow extends ConsumerWidget {
  const _RelatedRow({required this.productId, required this.categoryId});

  final String productId;
  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final related = ref.watch(relatedProductsProvider(productId, categoryId)).value ?? const [];
    if (related.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.featuredTitle),
        SizedBox(
          height: 230,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            itemCount: related.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) => ProductCard(
              width: 156,
              product: related[i],
              onTap: () => context.push(AppRoutes.product(related[i].id)),
            ),
          ),
        ),
      ],
    );
  }
}

/// While details load: the card's photo (landing from the hero flight) with a
/// spinner under it, so the page never flashes empty.
class _LoadingWithPhoto extends StatelessWidget {
  const _LoadingWithPhoto({required this.hero});

  final ProductHero hero;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: _ProductBody._heroHeight,
          child: Hero(tag: hero.tag, child: AppNetworkImage(path: hero.imageUrl)),
        ),
        const Expanded(child: LoadingView()),
      ],
    );
  }
}
