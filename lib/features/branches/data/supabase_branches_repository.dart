import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/branch.dart';

part 'supabase_branches_repository.g.dart';

class SupabaseBranchesRepository implements BranchesRepository {
  SupabaseBranchesRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Branch>> fetchBranches() async {
    final rows = await _client.from('branches').select().order('name_ar', ascending: true);
    return rows
        .map((r) => Branch(
              id: r['id'] as String,
              nameAr: r['name_ar'] as String,
              nameEn: r['name_en'] as String,
              cityAr: r['city_ar'] as String,
              cityEn: r['city_en'] as String,
              address: r['address'] as String,
              lat: (r['lat'] as num).toDouble(),
              lng: (r['lng'] as num).toDouble(),
              phone: r['phone'] as String?,
              openingHours: r['opening_hours'] as String?,
            ))
        .toList();
  }
}

@Riverpod(keepAlive: true)
BranchesRepository branchesRepository(Ref ref) =>
    SupabaseBranchesRepository(ref.watch(supabaseClientProvider));

@Riverpod(keepAlive: true)
Future<List<Branch>> branches(Ref ref) => ref.watch(branchesRepositoryProvider).fetchBranches();
