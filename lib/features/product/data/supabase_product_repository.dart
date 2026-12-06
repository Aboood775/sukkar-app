import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../menu/data/menu_dtos.dart';
import '../domain/product_details.dart';

part 'supabase_product_repository.g.dart';

class SupabaseProductRepository implements ProductRepository {
  SupabaseProductRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<ProductDetails?> fetchProduct(String id) async {
    final row = await _client
        .from('products')
        .select('*, product_options(*)')
        .eq('id', id)
        .order('sort_order', ascending: true, referencedTable: 'product_options')
        .maybeSingle();
    if (row == null) return null;

    final dto = ProductDto.fromJson(row);
    final options = (dto.productOptions ?? const [])
        .map((json) => ProductOptionDto.fromJson(json).toEntity())
        .toList();
    return ProductDetails(product: dto.toEntity(), options: options);
  }
}

@Riverpod(keepAlive: true)
ProductRepository productRepository(Ref ref) =>
    SupabaseProductRepository(ref.watch(supabaseClientProvider));
