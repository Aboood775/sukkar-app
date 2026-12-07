import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/geolocator_location_repository.dart';
import '../data/supabase_branches_repository.dart';
import '../domain/geo.dart';

part 'branches_providers.g.dart';

/// The person's location, fetched only when asked for (the map screen asks
/// on open). `null` = not requested yet.
@Riverpod(keepAlive: true)
class UserLocation extends _$UserLocation {
  @override
  Future<LatLng?> build() async => null;

  Future<void> locate() async {
    state = const AsyncLoading(); // keeps the previous value while loading
    state = await AsyncValue.guard(() => ref.read(locationRepositoryProvider).currentLocation());
  }
}

/// All branches, nearest first once the location is known.
@riverpod
Future<List<NearbyBranch>> nearbyBranches(Ref ref) async {
  final branches = await ref.watch(branchesProvider.future);
  final here = ref.watch(userLocationProvider).value;
  return sortByDistance(branches, here);
}

/// Map tiles come from the network; tests switch them off.
@Riverpod(keepAlive: true)
bool mapTilesEnabled(Ref ref) => true;
