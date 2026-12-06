import 'package:freezed_annotation/freezed_annotation.dart';

import '../../menu/domain/entities.dart';

part 'product_details.freezed.dart';

@freezed
abstract class ProductDetails with _$ProductDetails {
  const factory ProductDetails({
    required Product product,
    @Default(<ProductOption>[]) List<ProductOption> options,
  }) = _ProductDetails;
}

abstract interface class ProductRepository {
  /// Returns `null` when no product has this id.
  Future<ProductDetails?> fetchProduct(String id);
}
