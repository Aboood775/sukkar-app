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
import '../../../core/widgets/quantity_stepper.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/cart_line.dart';
import 'cart_providers.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final lines = ref.watch(cartProvider);
    final cart = ref.read(cartProvider.notifier);
    final subtotal = ref.watch(cartSubtotalProvider);

    return Scaffold(
      body: AppBackground(
        glowStrength: .6,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 8),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: l10n.back,
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.home),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(l10n.cart, style: theme.textTheme.displaySmall?.copyWith(fontSize: 28))),
                    if (lines.isNotEmpty)
                      TextButton(
                        onPressed: cart.clear,
                        style: TextButton.styleFrom(foregroundColor: t.error),
                        child: Text(l10n.clearCart),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: lines.isEmpty
                    ? MessageView(
                        icon: Icons.shopping_bag_outlined,
                        title: l10n.emptyCartTitle,
                        body: l10n.emptyCartBody,
                        actionLabel: l10n.goToMenu,
                        actionIcon: Icons.menu_book_outlined,
                        onAction: () => context.go(AppRoutes.menu),
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                        children: [
                          for (final line in lines) ...[
                            _CartLineTile(
                              line: line,
                              onIncrement: () => cart.increment(line.key),
                              onDecrement: () => cart.decrement(line.key),
                            ),
                            const SizedBox(height: 10),
                          ],
                          const SizedBox(height: 4),
                          GlassCard(
                            child: Column(
                              children: [
                                _SummaryRow(label: l10n.subtotal, value: formatPrice(l10n, subtotal)),
                                _SummaryRow(label: l10n.deliveryFee, value: l10n.deliveryFeeLater, muted: true),
                                Divider(height: 18, color: t.bd2),
                                _SummaryRow(label: l10n.total, value: formatPrice(l10n, subtotal), strong: true),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.info_outline_rounded, size: 16, color: t.t3),
                              const SizedBox(width: 6),
                              Expanded(child: Text(l10n.pricesUpdatedNote, style: theme.textTheme.bodySmall)),
                            ],
                          ),
                        ],
                      ),
              ),
              if (lines.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                  child: PillButton(
                    big: true,
                    expand: true,
                    label: l10n.continueToCheckout,
                    trailing: formatPrice(l10n, subtotal),
                    onPressed: () => context.push(AppRoutes.checkout),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({required this.line, required this.onIncrement, required this.onDecrement});

  final CartLine line;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final option = context.pickOrNull(line.optionNameAr, line.optionNameEn);

    return GlassCard(
      radius: 22,
      padding: const EdgeInsets.all(10),
      onTap: () => context.push(AppRoutes.product(line.productId)),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 64,
            child: AppNetworkImage(path: line.imageUrl, borderRadius: BorderRadius.circular(16)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.pick(line.nameAr, line.nameEn),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600, fontSize: 14.5),
                ),
                if (option != null) Text(option, style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
                const SizedBox(height: 2),
                Text(
                  formatPrice(l10n, line.lineTotal),
                  style: theme.textTheme.titleSmall?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          QuantityStepper(
            quantity: line.quantity,
            canIncrement: line.quantity < maxLineQuantity,
            onIncrement: onIncrement,
            onDecrement: onDecrement,
            decrementIcon: line.quantity == 1 ? Icons.delete_outline_rounded : Icons.remove_rounded,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.muted = false, this.strong = false});

  final String label;
  final String value;
  final bool muted;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    final base = strong
        ? theme.textTheme.titleMedium
        : theme.textTheme.bodyMedium?.copyWith(color: t.t2);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text(label, style: base),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: base?.copyWith(
                color: strong ? t.brand : (muted ? t.t3 : t.tx),
                fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
