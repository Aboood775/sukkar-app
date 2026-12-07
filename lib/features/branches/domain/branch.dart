import 'package:freezed_annotation/freezed_annotation.dart';

part 'branch.freezed.dart';

@freezed
abstract class Branch with _$Branch {
  const factory Branch({
    required String id,
    required String nameAr,
    required String nameEn,
    required String cityAr,
    required String cityEn,
    required String address,
    required double lat,
    required double lng,
    String? phone,
    String? openingHours,
  }) = _Branch;
}

abstract interface class BranchesRepository {
  Future<List<Branch>> fetchBranches();
}
