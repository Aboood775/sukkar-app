// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productDetails)
final productDetailsProvider = ProductDetailsFamily._();

final class ProductDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProductDetails?>,
          ProductDetails?,
          FutureOr<ProductDetails?>
        >
    with $FutureModifier<ProductDetails?>, $FutureProvider<ProductDetails?> {
  ProductDetailsProvider._({
    required ProductDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailsHash();

  @override
  String toString() {
    return r'productDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProductDetails?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProductDetails?> create(Ref ref) {
    final argument = this.argument as String;
    return productDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailsHash() => r'9ca49a7e6f6a661a9523afed239cb710fcb825d8';

final class ProductDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProductDetails?>, String> {
  ProductDetailsFamily._()
    : super(
        retry: null,
        name: r'productDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailsProvider call(String productId) =>
      ProductDetailsProvider._(argument: productId, from: this);

  @override
  String toString() => r'productDetailsProvider';
}

/// "الأكثر طلباً" under a product: popular picks from the same category
/// first, topped up with popular items from elsewhere; never the product itself.

@ProviderFor(relatedProducts)
final relatedProductsProvider = RelatedProductsFamily._();

/// "الأكثر طلباً" under a product: popular picks from the same category
/// first, topped up with popular items from elsewhere; never the product itself.

final class RelatedProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Product>>,
          List<Product>,
          FutureOr<List<Product>>
        >
    with $FutureModifier<List<Product>>, $FutureProvider<List<Product>> {
  /// "الأكثر طلباً" under a product: popular picks from the same category
  /// first, topped up with popular items from elsewhere; never the product itself.
  RelatedProductsProvider._({
    required RelatedProductsFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'relatedProductsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$relatedProductsHash();

  @override
  String toString() {
    return r'relatedProductsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<Product>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Product>> create(Ref ref) {
    final argument = this.argument as (String, String);
    return relatedProducts(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is RelatedProductsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$relatedProductsHash() => r'3db500615786962310040bbf5b42e544c4b991b6';

/// "الأكثر طلباً" under a product: popular picks from the same category
/// first, topped up with popular items from elsewhere; never the product itself.

final class RelatedProductsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Product>>, (String, String)> {
  RelatedProductsFamily._()
    : super(
        retry: null,
        name: r'relatedProductsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// "الأكثر طلباً" under a product: popular picks from the same category
  /// first, topped up with popular items from elsewhere; never the product itself.

  RelatedProductsProvider call(String productId, String categoryId) =>
      RelatedProductsProvider._(argument: (productId, categoryId), from: this);

  @override
  String toString() => r'relatedProductsProvider';
}

/// The size/weight and quantity the user picked on the product screen.
/// Defaults to the first option once the details load.

@ProviderFor(ProductSelection)
final productSelectionProvider = ProductSelectionFamily._();

/// The size/weight and quantity the user picked on the product screen.
/// Defaults to the first option once the details load.
final class ProductSelectionProvider
    extends $NotifierProvider<ProductSelection, ProductSelectionState> {
  /// The size/weight and quantity the user picked on the product screen.
  /// Defaults to the first option once the details load.
  ProductSelectionProvider._({
    required ProductSelectionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productSelectionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productSelectionHash();

  @override
  String toString() {
    return r'productSelectionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductSelection create() => ProductSelection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductSelectionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductSelectionState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ProductSelectionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productSelectionHash() => r'13bed868aa2364466078b46d8fde94a625a59a41';

/// The size/weight and quantity the user picked on the product screen.
/// Defaults to the first option once the details load.

final class ProductSelectionFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductSelection,
          ProductSelectionState,
          ProductSelectionState,
          ProductSelectionState,
          String
        > {
  ProductSelectionFamily._()
    : super(
        retry: null,
        name: r'productSelectionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The size/weight and quantity the user picked on the product screen.
  /// Defaults to the first option once the details load.

  ProductSelectionProvider call(String productId) =>
      ProductSelectionProvider._(argument: productId, from: this);

  @override
  String toString() => r'productSelectionProvider';
}

/// The size/weight and quantity the user picked on the product screen.
/// Defaults to the first option once the details load.

abstract class _$ProductSelection extends $Notifier<ProductSelectionState> {
  late final _$args = ref.$arg as String;
  String get productId => _$args;

  ProductSelectionState build(String productId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProductSelectionState, ProductSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProductSelectionState, ProductSelectionState>,
              ProductSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
