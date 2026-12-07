import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/shell_scaffold.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../auth/presentation/sign_in_prompt.dart';
import '../domain/order.dart';
import 'order_status_ui.dart';
import 'orders_providers.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final signedIn = ref.watch(isSignedInProvider);

    final title = Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
      child: Text(l10n.myOrders, style: theme.textTheme.displaySmall?.copyWith(fontSize: 30)),
    );

    if (!signedIn) {
      return SafeArea(
        bottom: false,
        child: ListView(
          children: [
            title,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SignInPrompt(body: l10n.signInToSeeOrders, from: AppRoutes.orders),
            ),
          ],
        ),
      );
    }

    // Keep the realtime channel open while the list is on screen.
    ref.watch(liveOrderStatusesProvider);
    final orders = ref.watch(myOrdersProvider);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          title,
          Expanded(
            child: AsyncValueView(
              value: orders,
              onRetry: () => ref.invalidate(myOrdersProvider),
              data: (list) => list.isEmpty
                  ? MessageView(
                      icon: Icons.receipt_long_outlined,
                      title: l10n.noOrdersTitle,
                      body: l10n.noOrdersBody,
                      actionLabel: l10n.goToMenu,
                      actionIcon: Icons.menu_book_outlined,
                      onAction: () => context.go(AppRoutes.menu),
                    )
                  : RefreshIndicator(
                      onRefresh: () => ref.refresh(myOrdersProvider.future),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(18, 0, 18, floatingNavClearance),
                        itemCount: list.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, i) => _OrderCard(order: list[i]),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends ConsumerWidget {
  const _OrderCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final status = ref.watch(orderStatusProvider(order));
    final names = order.items.map((i) => context.pick(i.nameAr, i.nameEn)).toList();
    final summary = [
      ...names.take(2),
      if (names.length > 2) l10n.moreItems(names.length - 2),
    ].join('، ');

    return GlassCard(
      radius: 24,
      glow: status.isActive ? t.warmSoft : null,
      onTap: () => context.push(AppRoutes.order(order.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('#${order.shortCode}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  formatOrderDate(context, order.createdAt),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(color: t.t3),
                ),
              ),
              OrderStatusPill(status: status, type: order.type),
            ],
          ),
          const SizedBox(height: 10),
          Text(summary, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.storefront_outlined, size: 16, color: t.t3),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  context.pick(order.branchNameAr, order.branchNameEn),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(color: t.t2),
                ),
              ),
              Text(
                formatPrice(l10n, order.total),
                style: theme.textTheme.titleSmall?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
