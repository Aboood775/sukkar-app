import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String id,
    String? fullName,
    String? phone,
    String? defaultAddress,
  }) = _Profile;
}

abstract interface class ProfileRepository {
  Future<Profile?> fetchProfile(String userId);

  Future<Profile> updateProfile(Profile profile);
}
