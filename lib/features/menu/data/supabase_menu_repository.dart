import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/entities.dart';
import '../domain/menu_repository.dart';
import 'menu_dtos.dart';

part 'supabase_menu_repository.g.dart';

const _productColumns = '*, product_options(count)';

class SupabaseMenuRepository implements MenuRepository {
  SupabaseMenuRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Category>> fetchCategories() async {
    // Note: supabase_flutter's order() is descending unless told otherwise.
    final rows = await _client.from('categories').select().order('sort_order', ascending: true);
    return rows.map((row) => CategoryDto.fromJson(row).toEntity()).toList();
  }

  @override
  Future<List<Product>> fetchProducts({
    String? categoryId,
    String? query,
    List<String>? ids,
  }) async {
    var request = _client.from('products').select(_productColumns);
    if (categoryId != null) request = request.eq('category_id', categoryId);
    if (ids != null) request = request.inFilter('id', ids);
    final term = sanitizeSearchTerm(query);
    if (term.isNotEmpty) {
      request = request.or('name_ar.ilike.%$term%,name_en.ilike.%$term%');
    }
    final rows = await request.order('name_ar', ascending: true);
    return rows.map((row) => ProductDto.fromJson(row).toEntity()).toList();
  }

  @override
  Future<List<Product>> fetchFeatured({int limit = 8}) async {
    final rows = await _client
        .from('products')
        .select(_productColumns)
        .contains('tags', ['featured'])
        .eq('is_available', true)
        .limit(limit);
    return rows.map((row) => ProductDto.fromJson(row).toEntity()).toList();
  }
}

/// Strips characters that have meaning inside a PostgREST `or=(...)` filter
/// or an `ilike` pattern, so user input can never change the query shape.
String sanitizeSearchTerm(String? input) =>
    (input ?? '').replaceAll(RegExp(r'[,()%*\\:"]'), ' ').trim().replaceAll(RegExp(r'\s+'), ' ');

@Riverpod(keepAlive: true)
MenuRepository menuRepository(Ref ref) => SupabaseMenuRepository(ref.watch(supabaseClientProvider));
