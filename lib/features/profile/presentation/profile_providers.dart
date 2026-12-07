import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/presentation/auth_providers.dart';
import '../data/supabase_profile_repository.dart';
import '../domain/profile.dart';

part 'profile_providers.g.dart';

/// The signed-in user's profile; `null` when signed out.
@Riverpod(keepAlive: true)
class MyProfile extends _$MyProfile {
  @override
  Future<Profile?> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null || user.isAnonymous) return null;
    return await ref.read(profileRepositoryProvider).fetchProfile(user.id) ?? Profile(id: user.id);
  }

  /// Saves the profile. On failure the error is rethrown and the previous
  /// profile stays shown.
  Future<void> save({String? fullName, String? phone, String? defaultAddress}) async {
    final current = state.value;
    if (current == null) return;
    final updated = await ref.read(profileRepositoryProvider).updateProfile(
          current.copyWith(fullName: fullName, phone: phone, defaultAddress: defaultAddress),
        );
    if (ref.mounted) state = AsyncData(updated);
  }
}
