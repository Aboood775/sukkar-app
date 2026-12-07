// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CheckoutForm)
final checkoutFormProvider = CheckoutFormProvider._();

final class CheckoutFormProvider
    extends $NotifierProvider<CheckoutForm, CheckoutFormState> {
  CheckoutFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkoutFormProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkoutFormHash();

  @$internal
  @override
  CheckoutForm create() => CheckoutForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CheckoutFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CheckoutFormState>(value),
    );
  }
}

String _$checkoutFormHash() => r'0318e829630ae55b3bd394caea3b0f98849923bf';

abstract class _$CheckoutForm extends $Notifier<CheckoutFormState> {
  CheckoutFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CheckoutFormState, CheckoutFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CheckoutFormState, CheckoutFormState>,
              CheckoutFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Sends the cart as an order. `AsyncData(null)` = idle; `AsyncData(order)` =
/// placed (cart cleared); `AsyncError` = failed (cart kept).

@ProviderFor(PlaceOrder)
final placeOrderProvider = PlaceOrderProvider._();

/// Sends the cart as an order. `AsyncData(null)` = idle; `AsyncData(order)` =
/// placed (cart cleared); `AsyncError` = failed (cart kept).
final class PlaceOrderProvider
    extends $AsyncNotifierProvider<PlaceOrder, PlacedOrder?> {
  /// Sends the cart as an order. `AsyncData(null)` = idle; `AsyncData(order)` =
  /// placed (cart cleared); `AsyncError` = failed (cart kept).
  PlaceOrderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeOrderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeOrderHash();

  @$internal
  @override
  PlaceOrder create() => PlaceOrder();
}

String _$placeOrderHash() => r'f1839503a08f3f9e3f3bcda623079606ad2600df';

/// Sends the cart as an order. `AsyncData(null)` = idle; `AsyncData(order)` =
/// placed (cart cleared); `AsyncError` = failed (cart kept).

abstract class _$PlaceOrder extends $AsyncNotifier<PlacedOrder?> {
  FutureOr<PlacedOrder?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<PlacedOrder?>, PlacedOrder?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PlacedOrder?>, PlacedOrder?>,
              AsyncValue<PlacedOrder?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(placedOrder)
final placedOrderProvider = PlacedOrderFamily._();

final class PlacedOrderProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlacedOrder?>,
          PlacedOrder?,
          FutureOr<PlacedOrder?>
        >
    with $FutureModifier<PlacedOrder?>, $FutureProvider<PlacedOrder?> {
  PlacedOrderProvider._({
    required PlacedOrderFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'placedOrderProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$placedOrderHash();

  @override
  String toString() {
    return r'placedOrderProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PlacedOrder?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PlacedOrder?> create(Ref ref) {
    final argument = this.argument as String;
    return placedOrder(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PlacedOrderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$placedOrderHash() => r'cafd3ae94eb10f8f39f5a757f12cfcb864d1e172';

final class PlacedOrderFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PlacedOrder?>, String> {
  PlacedOrderFamily._()
    : super(
        retry: null,
        name: r'placedOrderProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlacedOrderProvider call(String orderId) =>
      PlacedOrderProvider._(argument: orderId, from: this);

  @override
  String toString() => r'placedOrderProvider';
}
