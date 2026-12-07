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

/// Offers the user tapped "Later" on during this session.

@ProviderFor(DismissedOffers)
final dismissedOffersProvider = DismissedOffersProvider._();

/// Offers the user tapped "Later" on during this session.
final class DismissedOffersProvider
    extends $NotifierProvider<DismissedOffers, Set<String>> {
  /// Offers the user tapped "Later" on during this session.
  DismissedOffersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dismissedOffersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dismissedOffersHash();

  @$internal
  @override
  DismissedOffers create() => DismissedOffers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$dismissedOffersHash() => r'7cebac6a785484702789f7ce12f689f51e53208d';

/// Offers the user tapped "Later" on during this session.

abstract class _$DismissedOffers extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Active offers minus the ones dismissed this session.

@ProviderFor(visibleOffers)
final visibleOffersProvider = VisibleOffersProvider._();

/// Active offers minus the ones dismissed this session.

final class VisibleOffersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Offer>>,
          List<Offer>,
          FutureOr<List<Offer>>
        >
    with $FutureModifier<List<Offer>>, $FutureProvider<List<Offer>> {
  /// Active offers minus the ones dismissed this session.
  VisibleOffersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleOffersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleOffersHash();

  @$internal
  @override
  $FutureProviderElement<List<Offer>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Offer>> create(Ref ref) {
    return visibleOffers(ref);
  }
}

String _$visibleOffersHash() => r'35fd83445e0be36017283d13e45ad61a6c445623';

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
