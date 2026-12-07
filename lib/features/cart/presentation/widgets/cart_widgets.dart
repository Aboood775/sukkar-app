import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/utils/price_format.dart';
import '../../../../core/widgets/glass.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../cart_providers.dart';

/// Round glass cart button with a count badge (screen headers).
class CartButton extends ConsumerWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final count = ref.watch(cartCountProvider);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        RoundIconButton(
          icon: Icons.shopping_bag_outlined,
          tooltip: AppLocalizations.of(context).cart,
          onPressed: () => context.push(AppRoutes.cart),
        ),
        if (count > 0)
          PositionedDirectional(
            top: -3,
            end: -3,
            child: Container(
              constraints: const BoxConstraints(minWidth: 19),
              height: 19,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.brand,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: t.bg, width: 2),
              ),
              child: Text(
                '$count',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: t.onBrand,
                      fontWeight: FontWeight.w700,
                      fontSize: 10.5,
                      height: 1,
                    ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Floating "n items · View cart · total" bar shown above the nav.
class CartBar extends ConsumerWidget {
  const CartBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l10n = AppLocalizations.of(context);
    final count = ref.watch(cartCountProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final text = Theme.of(context).textTheme.labelLarge?.copyWith(color: t.onAccent, fontWeight: FontWeight.w600);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, animation) => SizeTransition(sizeFactor: animation, child: FadeTransition(opacity: animation, child: child)),
      child: count == 0
          ? const SizedBox.shrink()
          : Padding(
              key: const ValueKey('cart-bar'),
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
              child: Semantics(
                button: true,
                label: l10n.viewCart,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [t.accent1, t.accent2],
                    ),
                    boxShadow: [BoxShadow(color: t.accent2.withValues(alpha: .5), blurRadius: 22, offset: const Offset(0, 10), spreadRadius: -10)],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => context.push(AppRoutes.cart),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: t.onAccent.withValues(alpha: .12), borderRadius: BorderRadius.circular(8)),
                              child: Text('$count', style: text),
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(l10n.viewCart, style: text)),
                            Text(formatPrice(l10n, subtotal), style: text),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
