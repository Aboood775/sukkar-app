import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../branches/data/supabase_branches_repository.dart';
import 'checkout_providers.dart';

class OrderPlacedScreen extends ConsumerWidget {
  const OrderPlacedScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final order = ref.watch(placedOrderProvider(orderId));
    final branches = ref.watch(branchesProvider).value ?? const [];

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: AsyncValueView(
              value: order,
              onRetry: () => ref.invalidate(placedOrderProvider(orderId)),
              data: (placed) {
                if (placed == null) {
                  return MessageView(
                    icon: Icons.receipt_long_outlined,
                    title: l10n.errorGeneric,
                    actionLabel: l10n.backToHome,
                    onAction: () => context.go(AppRoutes.home),
                  );
                }
                final branch = branches.where((b) => b.id == placed.branchId).firstOrNull;
                final branchName = branch == null ? '' : context.pick(branch.nameAr, branch.nameEn);
                return Column(
                  children: [
                    const Spacer(),
                    Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        color: t.okSoft,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: t.okSoft, spreadRadius: 14)],
                      ),
                      child: Icon(Icons.check_rounded, size: 56, color: t.ok),
                    ),
                    const SizedBox(height: 28),
                    Text(l10n.orderPlacedTitle, style: theme.textTheme.displaySmall?.copyWith(fontSize: 30)),
                    const SizedBox(height: 6),
                    Text(
                      l10n.orderPlacedBody(branchName),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(color: t.t2),
                    ),
                    const SizedBox(height: 22),
                    GlassCard(
                      child: Column(
                        children: [
                          _Row(label: l10n.orderNumber, value: '#${placed.shortCode}'),
                          Divider(height: 18, color: t.bd2),
                          _Row(label: l10n.total, value: formatPrice(l10n, placed.total), strong: true),
                        ],
                      ),
                    ),
                    const Spacer(flex: 2),
                    PillButton(
                      big: true,
                      expand: true,
                      label: l10n.trackOrder,
                      icon: Icons.local_shipping_outlined,
                      onPressed: () => context.go(AppRoutes.order(placed.id)),
                    ),
                    const SizedBox(height: 10),
                    PillButton(
                      expand: true,
                      variant: PillVariant.neutral,
                      label: l10n.backToHome,
                      icon: Icons.home_rounded,
                      onPressed: () => context.go(AppRoutes.home),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.strong = false});

  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: t.t2))),
        Text(
          value,
          style: (strong ? theme.textTheme.titleMedium : theme.textTheme.titleSmall)?.copyWith(
            color: strong ? t.brand : t.tx,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
