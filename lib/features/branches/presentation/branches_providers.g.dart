// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branches_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The person's location, fetched only when asked for (the map screen asks
/// on open). `null` = not requested yet.

@ProviderFor(UserLocation)
final userLocationProvider = UserLocationProvider._();

/// The person's location, fetched only when asked for (the map screen asks
/// on open). `null` = not requested yet.
final class UserLocationProvider
    extends $AsyncNotifierProvider<UserLocation, LatLng?> {
  /// The person's location, fetched only when asked for (the map screen asks
  /// on open). `null` = not requested yet.
  UserLocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userLocationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userLocationHash();

  @$internal
  @override
  UserLocation create() => UserLocation();
}

String _$userLocationHash() => r'08e30d1ed9f462a7e66116a453da09dada29a305';

/// The person's location, fetched only when asked for (the map screen asks
/// on open). `null` = not requested yet.

abstract class _$UserLocation extends $AsyncNotifier<LatLng?> {
  FutureOr<LatLng?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LatLng?>, LatLng?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LatLng?>, LatLng?>,
              AsyncValue<LatLng?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// All branches, nearest first once the location is known.

@ProviderFor(nearbyBranches)
final nearbyBranchesProvider = NearbyBranchesProvider._();

/// All branches, nearest first once the location is known.

final class NearbyBranchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<NearbyBranch>>,
          List<NearbyBranch>,
          FutureOr<List<NearbyBranch>>
        >
    with
        $FutureModifier<List<NearbyBranch>>,
        $FutureProvider<List<NearbyBranch>> {
  /// All branches, nearest first once the location is known.
  NearbyBranchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nearbyBranchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nearbyBranchesHash();

  @$internal
  @override
  $FutureProviderElement<List<NearbyBranch>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<NearbyBranch>> create(Ref ref) {
    return nearbyBranches(ref);
  }
}

String _$nearbyBranchesHash() => r'13a8bea37c3294157bf7a0f417609e48c71d9fa9';

/// Map tiles come from the network; tests switch them off.

@ProviderFor(mapTilesEnabled)
final mapTilesEnabledProvider = MapTilesEnabledProvider._();

/// Map tiles come from the network; tests switch them off.

final class MapTilesEnabledProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Map tiles come from the network; tests switch them off.
  MapTilesEnabledProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapTilesEnabledProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapTilesEnabledHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return mapTilesEnabled(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$mapTilesEnabledHash() => r'8712b00fd4954719d912684636e5f21401fa53b0';
