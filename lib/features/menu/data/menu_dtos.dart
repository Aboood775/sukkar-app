import 'package:json_annotation/json_annotation.dart';

import '../domain/entities.dart';

part 'menu_dtos.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class CategoryDto {
  CategoryDto({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    this.imageUrl,
    this.sortOrder = 0,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> json) => _$CategoryDtoFromJson(json);

  final String id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String? imageUrl;
  final int sortOrder;

  Category toEntity() => Category(
        id: id,
        slug: slug,
        nameAr: nameAr,
        nameEn: nameEn,
        imageUrl: imageUrl,
        sortOrder: sortOrder,
      );
}

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class ProductDto {
  ProductDto({
    required this.id,
    required this.categoryId,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    this.descriptionAr,
    this.descriptionEn,
    required this.price,
    this.imageUrl,
    this.isAvailable = true,
    this.tags = const [],
    this.productOptions,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) => _$ProductDtoFromJson(json);

  final String id;
  final String categoryId;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String? descriptionAr;
  final String? descriptionEn;
  final num price;
  final String? imageUrl;
  final bool isAvailable;
  final List<String> tags;

  /// Either `[{count: n}]` (aggregate) or a list of option rows.
  final List<Map<String, dynamic>>? productOptions;

  int get optionCount {
    final rows = productOptions;
    if (rows == null || rows.isEmpty) return 0;
    final count = rows.first['count'];
    return count is num ? count.toInt() : rows.length;
  }

  Product toEntity() => Product(
        id: id,
        categoryId: categoryId,
        slug: slug,
        nameAr: nameAr,
        nameEn: nameEn,
        descriptionAr: descriptionAr,
        descriptionEn: descriptionEn,
        price: price.toDouble(),
        imageUrl: imageUrl,
        isAvailable: isAvailable,
        tags: tags,
        optionCount: optionCount,
      );
}

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class ProductOptionDto {
  ProductOptionDto({
    required this.id,
    required this.productId,
    required this.nameAr,
    required this.nameEn,
    this.priceDelta = 0,
    this.sortOrder = 0,
  });

  factory ProductOptionDto.fromJson(Map<String, dynamic> json) => _$ProductOptionDtoFromJson(json);

  final String id;
  final String productId;
  final String nameAr;
  final String nameEn;
  final num priceDelta;
  final int sortOrder;

  ProductOption toEntity() => ProductOption(
        id: id,
        productId: productId,
        nameAr: nameAr,
        nameEn: nameEn,
        priceDelta: priceDelta.toDouble(),
        sortOrder: sortOrder,
      );
}
