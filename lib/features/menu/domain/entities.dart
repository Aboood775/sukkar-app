import 'package:freezed_annotation/freezed_annotation.dart';

part 'entities.freezed.dart';

@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String slug,
    required String nameAr,
    required String nameEn,
    String? imageUrl,
    @Default(0) int sortOrder,
  }) = _Category;
}

@freezed
abstract class Product with _$Product {
  const Product._();

  const factory Product({
    required String id,
    required String categoryId,
    required String slug,
    required String nameAr,
    required String nameEn,
    String? descriptionAr,
    String? descriptionEn,
    required double price,
    String? imageUrl,
    @Default(true) bool isAvailable,
    @Default(<String>[]) List<String> tags,

    /// Number of size/weight options. When > 0, [price] is the starting price.
    @Default(0) int optionCount,
  }) = _Product;

  bool get hasOptions => optionCount > 0;
  bool get isFeatured => tags.contains('featured');
}

@freezed
abstract class ProductOption with _$ProductOption {
  const factory ProductOption({
    required String id,
    required String productId,
    required String nameAr,
    required String nameEn,
    @Default(0) double priceDelta,
    @Default(0) int sortOrder,
  }) = _ProductOption;
}
