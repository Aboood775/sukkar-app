import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/recommendation.dart';

part 'supabase_recommendations_repository.g.dart';

/// Picks come from the `recommendations` Edge Function (order history +
/// current occasion, chosen by Gemini with a rule-based fallback).
class SupabaseRecommendationsRepository implements RecommendationsRepository {
  SupabaseRecommendationsRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<Recommendations> fetch() async {
    final response = await _client.functions.invoke('recommendations', body: const {});
    final data = response.data;
    return Recommendations.fromJson(data is Map ? data.cast<String, dynamic>() : const {});
  }
}

@Riverpod(keepAlive: true)
RecommendationsRepository recommendationsRepository(Ref ref) =>
    SupabaseRecommendationsRepository(ref.watch(supabaseClientProvider));
