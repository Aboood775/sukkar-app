import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/preferences.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../menu/data/supabase_menu_repository.dart';
import '../../menu/domain/entities.dart';
import '../data/supabase_recommendations_repository.dart';
import '../domain/recommendation.dart';

part 'recommendations_providers.g.dart';

const _cacheKey = 'recommendations_v1';

/// A nice-to-have row: if it fails, hide it rather than retrying in a loop.
Duration? _noRetry(int retryCount, Object error) => null;

/// Today's picks for this user. Cached for the day so Home doesn't spend the
/// AI quota on every launch; pull-to-refresh asks again.
@Riverpod(keepAlive: true, retry: _noRetry)
class MyRecommendations extends _$MyRecommendations {
  @override
  Future<Recommendations> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null || user.isAnonymous) return const Recommendations(items: []);
    final cached = _readCache(user.id);
    if (cached != null) return cached;
    return _fetch(user.id);
  }

  Future<void> refresh() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    state = await AsyncValue.guard(() => _fetch(user.id));
  }

  Future<Recommendations> _fetch(String userId) async {
    final picks = await ref.read(recommendationsRepositoryProvider).fetch();
    ref.read(sharedPreferencesProvider).setString(
          _cacheKey,
          jsonEncode({'user': userId, 'day': _today(), 'data': picks.toJson()}),
        );
    return picks;
  }

  Recommendations? _readCache(String userId) {
    final raw = ref.read(sharedPreferencesProvider).getString(_cacheKey);
    if (raw == null) return null;
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      if (json['user'] != userId || json['day'] != _today()) return null;
      return Recommendations.fromJson((json['data'] as Map).cast());
    } catch (_) {
      return null;
    }
  }

  static String _today() => DateTime.now().toIso8601String().substring(0, 10);
}

/// A recommended product with its reason, in the order picked.
typedef RecommendedProduct = ({Product product, Recommendation reason});

@Riverpod(keepAlive: true, retry: _noRetry)
Future<List<RecommendedProduct>> recommendedProducts(Ref ref) async {
  final picks = await ref.watch(myRecommendationsProvider.future);
  if (picks.items.isEmpty) return const [];
  final products = await ref.watch(menuRepositoryProvider).fetchProducts(ids: [
    for (final p in picks.items) p.productId,
  ]);
  final byId = {for (final p in products) p.id: p};
  return [
    for (final pick in picks.items)
      if (byId[pick.productId] case final product? when product.isAvailable) (product: product, reason: pick),
  ];
}
