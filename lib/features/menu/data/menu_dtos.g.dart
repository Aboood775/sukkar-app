// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryDto _$CategoryDtoFromJson(Map<String, dynamic> json) => CategoryDto(
  id: json['id'] as String,
  slug: json['slug'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String,
  imageUrl: json['image_url'] as String?,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
);

ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => ProductDto(
  id: json['id'] as String,
  categoryId: json['category_id'] as String,
  slug: json['slug'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String,
  descriptionAr: json['description_ar'] as String?,
  descriptionEn: json['description_en'] as String?,
  price: json['price'] as num,
  imageUrl: json['image_url'] as String?,
  isAvailable: json['is_available'] as bool? ?? true,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  productOptions: (json['product_options'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
);

ProductOptionDto _$ProductOptionDtoFromJson(Map<String, dynamic> json) =>
    ProductOptionDto(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      priceDelta: json['price_delta'] as num? ?? 0,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );
