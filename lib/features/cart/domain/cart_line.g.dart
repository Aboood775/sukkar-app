// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartLine _$CartLineFromJson(Map<String, dynamic> json) => _CartLine(
  productId: json['productId'] as String,
  optionId: json['optionId'] as String?,
  nameAr: json['nameAr'] as String,
  nameEn: json['nameEn'] as String,
  optionNameAr: json['optionNameAr'] as String?,
  optionNameEn: json['optionNameEn'] as String?,
  unitPrice: (json['unitPrice'] as num).toDouble(),
  imageUrl: json['imageUrl'] as String?,
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$CartLineToJson(_CartLine instance) => <String, dynamic>{
  'productId': instance.productId,
  'optionId': instance.optionId,
  'nameAr': instance.nameAr,
  'nameEn': instance.nameEn,
  'optionNameAr': instance.optionNameAr,
  'optionNameEn': instance.optionNameEn,
  'unitPrice': instance.unitPrice,
  'imageUrl': instance.imageUrl,
  'quantity': instance.quantity,
};
