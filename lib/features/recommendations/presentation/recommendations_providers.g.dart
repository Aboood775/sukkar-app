// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendations_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's picks for this user. Cached for the day so Home doesn't spend the
/// AI quota on every launch; pull-to-refresh asks again.

@ProviderFor(MyRecommendations)
final myRecommendationsProvider = MyRecommendationsProvider._();

/// Today's picks for this user. Cached for the day so Home doesn't spend the
/// AI quota on every launch; pull-to-refresh asks again.
final class MyRecommendationsProvider
    extends $AsyncNotifierProvider<MyRecommendations, Recommendations> {
  /// Today's picks for this user. Cached for the day so Home doesn't spend the
  /// AI quota on every launch; pull-to-refresh asks again.
  MyRecommendationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'myRecommendationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myRecommendationsHash();

  @$internal
  @override
  MyRecommendations create() => MyRecommendations();
}

String _$myRecommendationsHash() => r'e7cdc3102a76962337217b5b25146aa9789ac056';

/// Today's picks for this user. Cached for the day so Home doesn't spend the
/// AI quota on every launch; pull-to-refresh asks again.

abstract class _$MyRecommendations extends $AsyncNotifier<Recommendations> {
  FutureOr<Recommendations> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Recommendations>, Recommendations>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Recommendations>, Recommendations>,
              AsyncValue<Recommendations>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(recommendedProducts)
final recommendedProductsProvider = RecommendedProductsProvider._();

final class RecommendedProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RecommendedProduct>>,
          List<RecommendedProduct>,
          FutureOr<List<RecommendedProduct>>
        >
    with
        $FutureModifier<List<RecommendedProduct>>,
        $FutureProvider<List<RecommendedProduct>> {
  RecommendedProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'recommendedProductsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recommendedProductsHash();

  @$internal
  @override
  $FutureProviderElement<List<RecommendedProduct>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RecommendedProduct>> create(Ref ref) {
    return recommendedProducts(ref);
  }
}

String _$recommendedProductsHash() =>
    r'b83807ffb06b5d865cfdf20af35c2095458d3ceb';
