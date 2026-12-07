// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's orders (newest first); empty when signed out.

@ProviderFor(myOrders)
final myOrdersProvider = MyOrdersProvider._();

/// The signed-in user's orders (newest first); empty when signed out.

final class MyOrdersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Order>>,
          List<Order>,
          FutureOr<List<Order>>
        >
    with $FutureModifier<List<Order>>, $FutureProvider<List<Order>> {
  /// The signed-in user's orders (newest first); empty when signed out.
  MyOrdersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myOrdersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myOrdersHash();

  @$internal
  @override
  $FutureProviderElement<List<Order>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Order>> create(Ref ref) {
    return myOrders(ref);
  }
}

String _$myOrdersHash() => r'b2035090cccd356d93cffca83eca6994c4e84c52';

@ProviderFor(orderDetails)
final orderDetailsProvider = OrderDetailsFamily._();

final class OrderDetailsProvider
    extends $FunctionalProvider<AsyncValue<Order?>, Order?, FutureOr<Order?>>
    with $FutureModifier<Order?>, $FutureProvider<Order?> {
  OrderDetailsProvider._({
    required OrderDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'orderDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orderDetailsHash();

  @override
  String toString() {
    return r'orderDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Order?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Order?> create(Ref ref) {
    final argument = this.argument as String;
    return orderDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orderDetailsHash() => r'a114fda4bcba10f2095f7eb577b37ddd92b9eba5';

final class OrderDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Order?>, String> {
  OrderDetailsFamily._()
    : super(
        retry: null,
        name: r'orderDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OrderDetailsProvider call(String id) =>
      OrderDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'orderDetailsProvider';
}

/// Live order statuses for the signed-in user, pushed by Supabase Realtime.

@ProviderFor(liveOrderStatuses)
final liveOrderStatusesProvider = LiveOrderStatusesProvider._();

/// Live order statuses for the signed-in user, pushed by Supabase Realtime.

final class LiveOrderStatusesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, OrderStatus>>,
          Map<String, OrderStatus>,
          Stream<Map<String, OrderStatus>>
        >
    with
        $FutureModifier<Map<String, OrderStatus>>,
        $StreamProvider<Map<String, OrderStatus>> {
  /// Live order statuses for the signed-in user, pushed by Supabase Realtime.
  LiveOrderStatusesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'liveOrderStatusesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$liveOrderStatusesHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, OrderStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, OrderStatus>> create(Ref ref) {
    return liveOrderStatuses(ref);
  }
}

String _$liveOrderStatusesHash() => r'2130ccd993b0c1bc1718e2ab53433d859f6044dd';

/// The freshest known status of [order]: the realtime value when it has
/// arrived, otherwise what was fetched.

@ProviderFor(orderStatus)
final orderStatusProvider = OrderStatusFamily._();

/// The freshest known status of [order]: the realtime value when it has
/// arrived, otherwise what was fetched.

final class OrderStatusProvider
    extends $FunctionalProvider<OrderStatus, OrderStatus, OrderStatus>
    with $Provider<OrderStatus> {
  /// The freshest known status of [order]: the realtime value when it has
  /// arrived, otherwise what was fetched.
  OrderStatusProvider._({
    required OrderStatusFamily super.from,
    required Order super.argument,
  }) : super(
         retry: null,
         name: r'orderStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orderStatusHash();

  @override
  String toString() {
    return r'orderStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<OrderStatus> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OrderStatus create(Ref ref) {
    final argument = this.argument as Order;
    return orderStatus(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrderStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrderStatus>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OrderStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orderStatusHash() => r'de7eed0362f7babac181a6cbf68e33b439ef12ff';

/// The freshest known status of [order]: the realtime value when it has
/// arrived, otherwise what was fetched.

final class OrderStatusFamily extends $Family
    with $FunctionalFamilyOverride<OrderStatus, Order> {
  OrderStatusFamily._()
    : super(
        retry: null,
        name: r'orderStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The freshest known status of [order]: the realtime value when it has
  /// arrived, otherwise what was fetched.

  OrderStatusProvider call(Order order) =>
      OrderStatusProvider._(argument: order, from: this);

  @override
  String toString() => r'orderStatusProvider';
}
