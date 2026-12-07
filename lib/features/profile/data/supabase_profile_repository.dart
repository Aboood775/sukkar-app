import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/profile.dart';

part 'supabase_profile_repository.g.dart';

class SupabaseProfileRepository implements ProfileRepository {
  SupabaseProfileRepository(this._client);

  final SupabaseClient _client;

  static const _columns = 'id, full_name, phone, default_address';

  static Profile _fromRow(Map<String, dynamic> row) => Profile(
        id: row['id'] as String,
        fullName: row['full_name'] as String?,
        phone: row['phone'] as String?,
        defaultAddress: row['default_address'] as String?,
      );

  static String? _clean(String? value) {
    final v = value?.trim();
    return v == null || v.isEmpty ? null : v;
  }

  @override
  Future<Profile?> fetchProfile(String userId) async {
    final row = await _client.from('profiles').select(_columns).eq('id', userId).maybeSingle();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<Profile> updateProfile(Profile profile) async {
    final row = await _client
        .from('profiles')
        .update({
          'full_name': _clean(profile.fullName),
          'phone': _clean(profile.phone),
          'default_address': _clean(profile.defaultAddress),
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', profile.id)
        .select(_columns)
        .single();
    return _fromRow(row);
  }
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) => SupabaseProfileRepository(ref.watch(supabaseClientProvider));
