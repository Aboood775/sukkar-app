// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The cart, persisted on the device. Adding the same product + option again
/// increases its quantity instead of adding a second line.

@ProviderFor(Cart)
final cartProvider = CartProvider._();

/// The cart, persisted on the device. Adding the same product + option again
/// increases its quantity instead of adding a second line.
final class CartProvider extends $NotifierProvider<Cart, List<CartLine>> {
  /// The cart, persisted on the device. Adding the same product + option again
  /// increases its quantity instead of adding a second line.
  CartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartHash();

  @$internal
  @override
  Cart create() => Cart();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CartLine> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CartLine>>(value),
    );
  }
}

String _$cartHash() => r'08e8315af7b12f4c30a68d76c0914df09d7ddf34';

/// The cart, persisted on the device. Adding the same product + option again
/// increases its quantity instead of adding a second line.

abstract class _$Cart extends $Notifier<List<CartLine>> {
  List<CartLine> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<CartLine>, List<CartLine>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<CartLine>, List<CartLine>>,
              List<CartLine>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Total number of pieces in the cart (for badges).

@ProviderFor(cartCount)
final cartCountProvider = CartCountProvider._();

/// Total number of pieces in the cart (for badges).

final class CartCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Total number of pieces in the cart (for badges).
  CartCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return cartCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$cartCountHash() => r'a88e54d2ce7b81bf1915eba899b4adcbb591dacd';

/// Estimated subtotal from the cart snapshot.

@ProviderFor(cartSubtotal)
final cartSubtotalProvider = CartSubtotalProvider._();

/// Estimated subtotal from the cart snapshot.

final class CartSubtotalProvider
    extends $FunctionalProvider<double, double, double>
    with $Provider<double> {
  /// Estimated subtotal from the cart snapshot.
  CartSubtotalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartSubtotalProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartSubtotalHash();

  @$internal
  @override
  $ProviderElement<double> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double create(Ref ref) {
    return cartSubtotal(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$cartSubtotalHash() => r'ccea95fa24ee3601d41260feee86ec42ed9e9f1d';
