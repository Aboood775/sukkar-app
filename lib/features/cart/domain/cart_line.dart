import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_line.freezed.dart';
part 'cart_line.g.dart';

/// One product + option in the cart, with a snapshot of names and price so
/// the cart can render offline. The server re-prices everything when the
/// order is placed, so [unitPrice] is only an estimate.
@freezed
abstract class CartLine with _$CartLine {
  const CartLine._();

  const factory CartLine({
    required String productId,
    String? optionId,
    required String nameAr,
    required String nameEn,
    String? optionNameAr,
    String? optionNameEn,
    required double unitPrice,
    String? imageUrl,
    @Default(1) int quantity,
  }) = _CartLine;

  factory CartLine.fromJson(Map<String, dynamic> json) => _$CartLineFromJson(json);

  /// Same product with the same option is the same line.
  String get key => '$productId:${optionId ?? '-'}';

  double get lineTotal => unitPrice * quantity;
}

/// Per-line quantity cap, matching the `place_order` check.
const maxLineQuantity = 50;

/// Max distinct lines, matching the `place_order` check.
const maxCartLines = 50;
