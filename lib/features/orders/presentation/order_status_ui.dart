import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../checkout/domain/checkout.dart';
import '../domain/order.dart';

extension OrderStatusText on OrderStatus {
  String label(AppLocalizations l10n, OrderType type) => switch (this) {
        OrderStatus.pending => l10n.statusPending,
        OrderStatus.preparing => l10n.statusPreparing,
        OrderStatus.onTheWay => l10n.statusOnTheWay,
        OrderStatus.ready => l10n.statusReady,
        OrderStatus.delivered => type == OrderType.pickup ? l10n.statusPickedUp : l10n.statusDelivered,
        OrderStatus.cancelled => l10n.statusCancelled,
      };

  String description(AppLocalizations l10n) => switch (this) {
        OrderStatus.pending => l10n.statusPendingBody,
        OrderStatus.preparing => l10n.statusPreparingBody,
        OrderStatus.onTheWay => l10n.statusOnTheWayBody,
        OrderStatus.ready => l10n.statusReadyBody,
        OrderStatus.delivered => l10n.statusDeliveredBody,
        OrderStatus.cancelled => l10n.statusCancelledBody,
      };

  IconData get icon => switch (this) {
        OrderStatus.pending => Icons.receipt_long_rounded,
        OrderStatus.preparing => Icons.soup_kitchen_rounded,
        OrderStatus.onTheWay => Icons.delivery_dining_rounded,
        OrderStatus.ready => Icons.storefront_rounded,
        OrderStatus.delivered => Icons.check_circle_rounded,
        OrderStatus.cancelled => Icons.cancel_rounded,
      };

  /// (foreground, background) for pills and badges.
  (Color, Color) colors(AppTokens t) => switch (this) {
        OrderStatus.delivered => (t.ok, t.okSoft),
        OrderStatus.cancelled => (t.error, t.error.withValues(alpha: .12)),
        OrderStatus.pending => (t.t2, t.s2),
        _ => (t.warm, t.warmSoft),
      };
}

/// `7 ديسمبر · 9:41 م` with Western digits, like the rest of the app.
String formatOrderDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final day = (DateFormat.MMMd(locale)..useNativeDigits = false).format(date);
  final time = (DateFormat.jm(locale)..useNativeDigits = false).format(date);
  return '$day · $time';
}

class OrderStatusPill extends StatelessWidget {
  const OrderStatusPill({super.key, required this.status, required this.type});

  final OrderStatus status;
  final OrderType type;

  @override
  Widget build(BuildContext context) {
    final (fg, bg) = status.colors(context.tokens);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 15, color: fg),
          const SizedBox(width: 5),
          Text(
            status.label(AppLocalizations.of(context), type),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: fg, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
