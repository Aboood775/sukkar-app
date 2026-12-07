import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../cart/domain/cart_line.dart';
import '../../menu/data/supabase_menu_repository.dart';
import '../../menu/domain/entities.dart';
import '../data/supabase_product_repository.dart';
import '../domain/product_details.dart';

part 'product_providers.freezed.dart';
part 'product_providers.g.dart';

@riverpod
Future<ProductDetails?> productDetails(Ref ref, String productId) =>
    ref.watch(productRepositoryProvider).fetchProduct(productId);

/// "الأكثر طلباً" under a product: popular picks from the same category
/// first, topped up with popular items from elsewhere; never the product itself.
@riverpod
Future<List<Product>> relatedProducts(Ref ref, String productId, String categoryId) async {
  final menu = ref.watch(menuRepositoryProvider);
  final (sameCategory, featured) = await (menu.fetchProducts(categoryId: categoryId), menu.fetchFeatured()).wait;
  final picks = <Product>[];
  final seen = {productId};
  void take(Iterable<Product> products) {
    for (final p in products) {
      if (picks.length == 6) return;
      if (p.isAvailable && seen.add(p.id)) picks.add(p);
    }
  }

  take(sameCategory.where((p) => p.isFeatured));
  take(sameCategory);
  take(featured);
  return picks;
}

const maxQuantity = 50;

@freezed
abstract class ProductSelectionState with _$ProductSelectionState {
  const ProductSelectionState._();

  const factory ProductSelectionState({
    ProductOption? option,
    @Default(1) int quantity,
  }) = _ProductSelectionState;

  double unitPrice(Product product) => product.price + (option?.priceDelta ?? 0);

  double total(Product product) => unitPrice(product) * quantity;

  CartLine toCartLine(Product product) => CartLine(
        productId: product.id,
        optionId: option?.id,
        nameAr: product.nameAr,
        nameEn: product.nameEn,
        optionNameAr: option?.nameAr,
        optionNameEn: option?.nameEn,
        unitPrice: unitPrice(product),
        imageUrl: product.imageUrl,
        quantity: quantity,
      );
}

/// The size/weight and quantity the user picked on the product screen.
/// Defaults to the first option once the details load.
@riverpod
class ProductSelection extends _$ProductSelection {
  @override
  ProductSelectionState build(String productId) {
    final details = ref.watch(productDetailsProvider(productId)).value;
    final options = details?.options ?? const <ProductOption>[];
    return ProductSelectionState(option: options.isEmpty ? null : options.first);
  }

  void selectOption(ProductOption option) => state = state.copyWith(option: option);

  void increment() {
    if (state.quantity < maxQuantity) state = state.copyWith(quantity: state.quantity + 1);
  }

  void decrement() {
    if (state.quantity > 1) state = state.copyWith(quantity: state.quantity - 1);
  }
}
