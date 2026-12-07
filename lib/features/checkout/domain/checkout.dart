import 'package:freezed_annotation/freezed_annotation.dart';

import '../../cart/domain/cart_line.dart';

part 'checkout.freezed.dart';

enum OrderType {
  delivery('delivery'),
  pickup('pickup');

  const OrderType(this.dbValue);

  /// Value stored in `orders.type`.
  final String dbValue;
}

@freezed
abstract class PlaceOrderRequest with _$PlaceOrderRequest {
  const factory PlaceOrderRequest({
    required String branchId,
    required OrderType type,
    String? address,
    String? notes,
    required List<CartLine> lines,
  }) = _PlaceOrderRequest;
}

/// The order as the server stored it (server-computed total).
@freezed
abstract class PlacedOrder with _$PlacedOrder {
  const PlacedOrder._();

  const factory PlacedOrder({
    required String id,
    required String branchId,
    required OrderType type,
    required double total,
    required DateTime createdAt,
  }) = _PlacedOrder;

  /// Short code shown to people, e.g. `A3F2`.
  String get shortCode => id.replaceAll('-', '').substring(0, 4).toUpperCase();
}

enum CheckoutFailure { itemUnavailable, invalidOrder, session, network, unknown }

class CheckoutException implements Exception {
  const CheckoutException(this.failure, [this.details]);

  final CheckoutFailure failure;
  final Object? details;

  @override
  String toString() => 'CheckoutException($failure, $details)';
}

abstract interface class CheckoutRepository {
  /// Places the order and returns it as stored. Throws [CheckoutException].
  Future<PlacedOrder> placeOrder(PlaceOrderRequest request);

  Future<PlacedOrder?> fetchOrder(String id);
}
