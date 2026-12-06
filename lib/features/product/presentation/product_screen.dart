import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../menu/domain/entities.dart';
import '../domain/product_details.dart';
import 'product_providers.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final details = ref.watch(productDetailsProvider(productId));

    return Scaffold(
      body: switch (details) {
        AsyncData(value: final ProductDetails data) => _ProductBody(details: data),
        AsyncData() => _CenteredWithBack(
            child: MessageView(
              icon: Icons.search_off,
              title: l10n.productNotFound,
              actionLabel: l10n.backToMenu,
              actionIcon: Icons.menu_book_outlined,
              onAction: () => context.go(AppRoutes.menu),
            ),
          ),
        AsyncError(:final error) => _CenteredWithBack(
            child: ErrorView(
              error: error,
              onRetry: () => ref.invalidate(productDetailsProvider(productId)),
            ),
          ),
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
    return SafeArea(
      child: Stack(
        children: [
          Positioned.fill(child: child),
          const PositionedDirectional(top: 8, start: 8, child: BackButton()),
        ],
      ),
    );
  }
}

class _ProductBody extends ConsumerWidget {
  const _ProductBody({required this.details});

  final ProductDetails details;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final product = details.product;
    final selection = ref.watch(productSelectionProvider(product.id));
    final selectionNotifier = ref.read(productSelectionProvider(product.id).notifier);
    final description = context.pickOrNull(product.descriptionAr, product.descriptionEn);

    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                stretch: true,
                backgroundColor: colors.surface,
                leading: const Padding(padding: EdgeInsets.all(6), child: _CircleBackButton()),
                flexibleSpace: FlexibleSpaceBar(
                  background: AppNetworkImage(path: product.imageUrl),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              context.pick(product.nameAr, product.nameEn),
                              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            formatPrice(l10n, selection.unitPrice(product)),
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      if (description != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          description,
                          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ],
                      if (!product.isAvailable) ...[
                        const SizedBox(height: 10),
                        Chip(
                          avatar: Icon(Icons.block, size: 16, color: colors.error),
                          label: Text(l10n.unavailable),
                        ),
                      ],
                      if (details.options.isNotEmpty) ...[
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.chooseOption,
                                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                            Text(
                              l10n.priceChangesWithOption,
                              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _OptionPicker(
                          product: product,
                          options: details.options,
                          selected: selection.option,
                          onSelect: selectionNotifier.selectOption,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                _QuantityStepper(
                  quantity: selection.quantity,
                  onIncrement: selectionNotifier.increment,
                  onDecrement: selectionNotifier.decrement,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: product.isAvailable
                        ? () => ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(l10n.addedToCartSoon)))
                        : null,
                    child: Row(
                      children: [
                        Expanded(child: Text(l10n.addToCart)),
                        Text(formatPrice(l10n, selection.total(product))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  const _CircleBackButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface.withValues(alpha: .92),
      shape: const CircleBorder(),
      child: const BackButton(),
    );
  }
}

class _OptionPicker extends StatelessWidget {
  const _OptionPicker({
    required this.product,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final Product product;
  final List<ProductOption> options;
  final ProductOption? selected;
  final ValueChanged<ProductOption> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in options)
          _OptionTile(
            label: context.pick(option.nameAr, option.nameEn),
            price: formatPrice(l10n, product.price + option.priceDelta),
            selected: option.id == selected?.id,
            onTap: () => onSelect(option),
            colors: colors,
            theme: theme,
          ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.price,
    required this.selected,
    required this.onTap,
    required this.colors,
    required this.theme,
  });

  final String label;
  final String price;
  final bool selected;
  final VoidCallback onTap;
  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: const BoxConstraints(minWidth: 100),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? colors.primaryContainer.withValues(alpha: .35) : colors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? colors.primary : colors.outlineVariant, width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              Text(
                price,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: selected ? colors.primary : colors.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: '+',
            onPressed: quantity < maxQuantity ? onIncrement : null,
            icon: const Icon(Icons.add),
          ),
          Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
          IconButton(
            tooltip: '−',
            onPressed: quantity > 1 ? onDecrement : null,
            icon: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
