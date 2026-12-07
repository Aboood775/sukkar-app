import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../checkout/domain/checkout.dart';
import '../domain/order.dart';
import 'order_status_ui.dart';
import 'orders_providers.dart';

/// One order with its live status (Supabase Realtime) and items.
class OrderDetailsScreen extends ConsumerWidget {
  const OrderDetailsScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final order = ref.watch(orderDetailsProvider(orderId));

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
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.orders),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        order.value == null ? l10n.myOrders : l10n.orderTitle(order.value!.shortCode),
                        style: theme.textTheme.displaySmall?.copyWith(fontSize: 26),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AsyncValueView(
                  value: order,
                  onRetry: () => ref.invalidate(orderDetailsProvider(orderId)),
                  data: (data) => data == null
                      ? MessageView(
                          icon: Icons.receipt_long_outlined,
                          title: l10n.errorGeneric,
                          actionLabel: l10n.myOrders,
                          onAction: () => context.go(AppRoutes.orders),
                        )
                      : RefreshIndicator(
                          onRefresh: () => ref.refresh(orderDetailsProvider(orderId).future),
                          child: _OrderBody(order: data),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderBody extends ConsumerWidget {
  const _OrderBody({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final status = ref.watch(orderStatusProvider(order));
    final live = ref.watch(liveOrderStatusesProvider).hasValue;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
      children: [
        _StatusCard(status: status, type: order.type, live: live && status.isActive),
        FieldLabel(text: l10n.orderDetails),
        GlassCard(
          child: Column(
            children: [
              _InfoRow(
                icon: order.type == OrderType.delivery ? Icons.delivery_dining_outlined : Icons.storefront_outlined,
                label: order.type == OrderType.delivery ? l10n.orderTypeDelivery : l10n.orderTypePickup,
                value: context.pick(order.branchNameAr, order.branchNameEn),
              ),
              if (order.address case final address?) ...[
                Divider(height: 18, color: t.bd2),
                _InfoRow(icon: Icons.home_outlined, label: l10n.deliveryAddress, value: address),
              ],
              Divider(height: 18, color: t.bd2),
              _InfoRow(
                icon: Icons.schedule_rounded,
                label: l10n.orderedAt,
                value: formatOrderDate(context, order.createdAt),
              ),
              if (order.notes case final notes?) ...[
                Divider(height: 18, color: t.bd2),
                _InfoRow(icon: Icons.edit_note_rounded, label: l10n.notes, value: notes),
              ],
            ],
          ),
        ),
        FieldLabel(text: l10n.items),
        for (final item in order.items) ...[
          _ItemTile(item: item),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 4),
        GlassCard(
          child: Row(
            children: [
              Expanded(child: Text(l10n.total, style: theme.textTheme.titleMedium)),
              Text(
                formatPrice(l10n, order.total),
                style: theme.textTheme.titleMedium?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.status, required this.type, required this.live});

  final OrderStatus status;
  final OrderType type;
  final bool live;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final (fg, bg) = status.colors(t);
    final steps = OrderStatus.timeline(type);
    final reached = status == OrderStatus.cancelled ? -1 : steps.indexOf(status);

    return GlassCard(
      glow: bg,
      borderColor: status == OrderStatus.cancelled ? t.error : null,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Container(
                  key: ValueKey(status),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18)),
                  child: Icon(status.icon, color: fg, size: 28),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      status.label(l10n, type),
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(status.description(l10n), style: theme.textTheme.bodyMedium?.copyWith(color: t.t2)),
                  ],
                ),
              ),
              if (live) _LiveBadge(label: l10n.liveTracking),
            ],
          ),
          if (status != OrderStatus.cancelled) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                for (var i = 0; i < steps.length; i++) ...[
                  _StepDot(done: i <= reached, current: i == reached),
                  if (i < steps.length - 1)
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: 3,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: i < reached ? t.brand : t.bd2,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < steps.length; i++)
                  Expanded(
                    child: Text(
                      steps[i].label(l10n, type),
                      textAlign: i == 0
                          ? TextAlign.start
                          : i == steps.length - 1
                              ? TextAlign.end
                              : TextAlign.center,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: i <= reached ? t.tx : t.t3,
                        fontWeight: i == reached ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.done, required this.current});

  final bool done;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: current ? 22 : 16,
      height: current ? 22 : 16,
      decoration: BoxDecoration(
        color: done ? t.brand : t.s2,
        shape: BoxShape.circle,
        border: Border.all(color: done ? t.brand : t.bd2, width: 2),
        boxShadow: current ? [BoxShadow(color: t.brandSoft, spreadRadius: 5)] : null,
      ),
      child: done ? Icon(Icons.check_rounded, size: current ? 14 : 10, color: t.onBrand) : null,
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: t.okSoft, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 7, height: 7, decoration: BoxDecoration(color: t.ok, shape: BoxShape.circle)),
          const SizedBox(width: 5),
          Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.ok, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconSquare(icon: icon, size: 32),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.bodySmall?.copyWith(color: t.t3)),
              Text(value, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.item});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final option = context.pickOrNull(item.optionNameAr, item.optionNameEn);
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.all(10),
      onTap: () => context.push(AppRoutes.product(item.productId)),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 52,
            child: AppNetworkImage(path: item.imageUrl, borderRadius: BorderRadius.circular(14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.pick(item.nameAr, item.nameEn),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  [?option, '× ${item.quantity}'].join(' · '),
                  style: theme.textTheme.bodySmall?.copyWith(color: t.t3),
                ),
              ],
            ),
          ),
          Text(formatPrice(l10n, item.lineTotal), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
