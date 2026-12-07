import 'package:freezed_annotation/freezed_annotation.dart';

import '../../checkout/domain/checkout.dart';

part 'order.freezed.dart';

enum OrderStatus {
  pending('pending'),
  preparing('preparing'),
  onTheWay('on_the_way'),
  ready('ready'),
  delivered('delivered'),
  cancelled('cancelled');

  const OrderStatus(this.dbValue);

  /// Value stored in `orders.status`.
  final String dbValue;

  static OrderStatus fromDb(String? value) =>
      values.firstWhere((s) => s.dbValue == value, orElse: () => OrderStatus.pending);

  bool get isActive => this != delivered && this != cancelled;

  /// The steps shown on the tracking timeline for an order of [type].
  static List<OrderStatus> timeline(OrderType type) => [
        pending,
        preparing,
        type == OrderType.delivery ? onTheWay : ready,
        delivered,
      ];
}

@freezed
abstract class OrderItem with _$OrderItem {
  const OrderItem._();

  const factory OrderItem({
    required String productId,
    required String nameAr,
    required String nameEn,
    String? optionNameAr,
    String? optionNameEn,
    String? imageUrl,
    required int quantity,
    required double unitPrice,
  }) = _OrderItem;

  double get lineTotal => unitPrice * quantity;
}

@freezed
abstract class Order with _$Order {
  const Order._();

  const factory Order({
    required String id,
    required OrderType type,
    required OrderStatus status,
    required double total,
    required DateTime createdAt,
    required String branchId,
    @Default('') String branchNameAr,
    @Default('') String branchNameEn,
    String? address,
    String? notes,
    @Default([]) List<OrderItem> items,
  }) = _Order;

  /// Short code shown to people, e.g. `A3F2` (same as [PlacedOrder.shortCode]).
  String get shortCode => id.replaceAll('-', '').substring(0, 4).toUpperCase();

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
}

abstract interface class OrdersRepository {
  /// The signed-in user's orders, newest first.
  Future<List<Order>> fetchOrders();

  Future<Order?> fetchOrder(String id);

  /// Live status of every order of [userId], keyed by order id. Emits on
  /// every change pushed by Supabase Realtime.
  Stream<Map<String, OrderStatus>> watchStatuses(String userId);
}
