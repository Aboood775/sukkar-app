import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import 'branch.dart';

/// Great-circle distance in kilometres (haversine).
double distanceKm(LatLng a, LatLng b) {
  const earthRadiusKm = 6371.0;
  double rad(double deg) => deg * math.pi / 180;
  final dLat = rad(b.latitude - a.latitude);
  final dLng = rad(b.longitude - a.longitude);
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(a.latitude)) * math.cos(rad(b.latitude)) * math.pow(math.sin(dLng / 2), 2);
  return 2 * earthRadiusKm * math.asin(math.sqrt(h));
}

/// A branch with its distance from the person, when their location is known.
typedef NearbyBranch = ({Branch branch, double? km});

/// Sorts [branches] nearest first when [from] is known; otherwise keeps order.
List<NearbyBranch> sortByDistance(List<Branch> branches, LatLng? from) {
  final list = [
    for (final b in branches) (branch: b, km: from == null ? null : distanceKm(from, b.location)),
  ];
  if (from != null) list.sort((a, b) => a.km!.compareTo(b.km!));
  return list;
}

extension BranchGeo on Branch {
  LatLng get location => LatLng(lat, lng);

  /// `opening_hours` is `HH:MM-HH:MM`; the closing time may be past midnight
  /// (e.g. `09:00-01:00`). Returns null when the hours can't be read.
  bool? isOpenAt(DateTime time) {
    final match = RegExp(r'^(\d{1,2}):(\d{2})\s*-\s*(\d{1,2}):(\d{2})$').firstMatch(openingHours?.trim() ?? '');
    if (match == null) return null;
    int minutes(int i) => int.parse(match.group(i)!) * 60 + int.parse(match.group(i + 1)!);
    final open = minutes(1);
    final close = minutes(3);
    final now = time.hour * 60 + time.minute;
    if (open == close) return true;
    return open < close ? now >= open && now < close : now >= open || now < close;
  }
}

enum LocationFailure { serviceDisabled, denied, deniedForever, unavailable }

class LocationException implements Exception {
  const LocationException(this.failure);

  final LocationFailure failure;

  @override
  String toString() => 'LocationException($failure)';
}

abstract interface class LocationRepository {
  /// The device's position. Asks for permission when needed; throws
  /// [LocationException] when it can't.
  Future<LatLng> currentLocation();

  /// Opens the system screen that fixes [failure] (location or app settings).
  Future<void> openSettings(LocationFailure failure);
}
