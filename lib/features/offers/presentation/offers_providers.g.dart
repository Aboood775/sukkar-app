// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offers_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(activeOffers)
final activeOffersProvider = ActiveOffersProvider._();

final class ActiveOffersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Offer>>,
          List<Offer>,
          FutureOr<List<Offer>>
        >
    with $FutureModifier<List<Offer>>, $FutureProvider<List<Offer>> {
  ActiveOffersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeOffersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeOffersHash();

  @$internal
  @override
  $FutureProviderElement<List<Offer>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Offer>> create(Ref ref) {
    return activeOffers(ref);
  }
}

String _$activeOffersHash() => r'ef015918d8ad1a8d25d854ae7c940afb8b035f84';

/// The offer and its products; `null` when the offer doesn't exist.

@ProviderFor(offerWithProducts)
final offerWithProductsProvider = OfferWithProductsFamily._();

/// The offer and its products; `null` when the offer doesn't exist.

final class OfferWithProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<OfferWithProducts?>,
          OfferWithProducts?,
          FutureOr<OfferWithProducts?>
        >
    with
        $FutureModifier<OfferWithProducts?>,
        $FutureProvider<OfferWithProducts?> {
  /// The offer and its products; `null` when the offer doesn't exist.
  OfferWithProductsProvider._({
    required OfferWithProductsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'offerWithProductsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$offerWithProductsHash();

  @override
  String toString() {
    return r'offerWithProductsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<OfferWithProducts?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OfferWithProducts?> create(Ref ref) {
    final argument = this.argument as String;
    return offerWithProducts(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OfferWithProductsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$offerWithProductsHash() => r'230396fb56e2abaa4964289328fbcd8a3ad500d5';

/// The offer and its products; `null` when the offer doesn't exist.

final class OfferWithProductsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<OfferWithProducts?>, String> {
  OfferWithProductsFamily._()
    : super(
        retry: null,
        name: r'offerWithProductsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The offer and its products; `null` when the offer doesn't exist.

  OfferWithProductsProvider call(String offerId) =>
      OfferWithProductsProvider._(argument: offerId, from: this);

  @override
  String toString() => r'offerWithProductsProvider';
}
