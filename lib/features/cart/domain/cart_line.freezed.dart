// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartLine {

 String get productId; String? get optionId; String get nameAr; String get nameEn; String? get optionNameAr; String? get optionNameEn; double get unitPrice; String? get imageUrl; int get quantity;
/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartLineCopyWith<CartLine> get copyWith => _$CartLineCopyWithImpl<CartLine>(this as CartLine, _$identity);

  /// Serializes this CartLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLine&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.optionNameAr, _this.optionNameAr) || other.optionNameAr == _this.optionNameAr)&&(identical(other.optionNameEn, _this.optionNameEn) || other.optionNameEn == _this.optionNameEn)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartLine;
  return Object.hash(runtimeType,_this.productId,_this.optionId,_this.nameAr,_this.nameEn,_this.optionNameAr,_this.optionNameEn,_this.unitPrice,_this.imageUrl,_this.quantity);
}

@override
String toString() {
  final _this = this as CartLine;
  return 'CartLine(productId: ${_this.productId}, optionId: ${_this.optionId}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, optionNameAr: ${_this.optionNameAr}, optionNameEn: ${_this.optionNameEn}, unitPrice: ${_this.unitPrice}, imageUrl: ${_this.imageUrl}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $CartLineCopyWith<$Res>  {
  factory $CartLineCopyWith(CartLine value, $Res Function(CartLine) _then) = _$CartLineCopyWithImpl;
@useResult
$Res call({
 String productId, String? optionId, String nameAr, String nameEn, String? optionNameAr, String? optionNameEn, double unitPrice, String? imageUrl, int quantity
});




}
/// @nodoc
class _$CartLineCopyWithImpl<$Res>
    implements $CartLineCopyWith<$Res> {
  _$CartLineCopyWithImpl(this._self, this._then);

  final CartLine _self;
  final $Res Function(CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? optionId = freezed,Object? nameAr = null,Object? nameEn = null,Object? optionNameAr = freezed,Object? optionNameEn = freezed,Object? unitPrice = null,Object? imageUrl = freezed,Object? quantity = null,}) {
  return _then(CartLine(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String?,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,optionNameAr: freezed == optionNameAr ? _self.optionNameAr : optionNameAr // ignore: cast_nullable_to_non_nullable
as String?,optionNameEn: freezed == optionNameEn ? _self.optionNameEn : optionNameEn // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CartLine].
extension CartLinePatterns on CartLine {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartLine value)  $default,){
final _that = this;
switch (_that) {
case _CartLine():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartLine value)?  $default,){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String? optionId,  String nameAr,  String nameEn,  String? optionNameAr,  String? optionNameEn,  double unitPrice,  String? imageUrl,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.productId,_that.optionId,_that.nameAr,_that.nameEn,_that.optionNameAr,_that.optionNameEn,_that.unitPrice,_that.imageUrl,_that.quantity);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String? optionId,  String nameAr,  String nameEn,  String? optionNameAr,  String? optionNameEn,  double unitPrice,  String? imageUrl,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _CartLine():
return $default(_that.productId,_that.optionId,_that.nameAr,_that.nameEn,_that.optionNameAr,_that.optionNameEn,_that.unitPrice,_that.imageUrl,_that.quantity);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String? optionId,  String nameAr,  String nameEn,  String? optionNameAr,  String? optionNameEn,  double unitPrice,  String? imageUrl,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.productId,_that.optionId,_that.nameAr,_that.nameEn,_that.optionNameAr,_that.optionNameEn,_that.unitPrice,_that.imageUrl,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartLine extends CartLine {
  const _CartLine({required this.productId, this.optionId, required this.nameAr, required this.nameEn, this.optionNameAr, this.optionNameEn, required this.unitPrice, this.imageUrl, this.quantity = 1}): super._();
  factory _CartLine.fromJson(Map<String, dynamic> json) => _$CartLineFromJson(json);

@override final  String productId;
@override final  String? optionId;
@override final  String nameAr;
@override final  String nameEn;
@override final  String? optionNameAr;
@override final  String? optionNameEn;
@override final  double unitPrice;
@override final  String? imageUrl;
@override@JsonKey() final  int quantity;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartLineCopyWith<_CartLine> get copyWith => __$CartLineCopyWithImpl<_CartLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLine&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.optionNameAr, optionNameAr) || other.optionNameAr == optionNameAr)&&(identical(other.optionNameEn, optionNameEn) || other.optionNameEn == optionNameEn)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,optionId,nameAr,nameEn,optionNameAr,optionNameEn,unitPrice,imageUrl,quantity);
}

@override
String toString() {
    return 'CartLine(productId: $productId, optionId: $optionId, nameAr: $nameAr, nameEn: $nameEn, optionNameAr: $optionNameAr, optionNameEn: $optionNameEn, unitPrice: $unitPrice, imageUrl: $imageUrl, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$CartLineCopyWith<$Res> implements $CartLineCopyWith<$Res> {
  factory _$CartLineCopyWith(_CartLine value, $Res Function(_CartLine) _then) = __$CartLineCopyWithImpl;
@override @useResult
$Res call({
 String productId, String? optionId, String nameAr, String nameEn, String? optionNameAr, String? optionNameEn, double unitPrice, String? imageUrl, int quantity
});




}
/// @nodoc
class __$CartLineCopyWithImpl<$Res>
    implements _$CartLineCopyWith<$Res> {
  __$CartLineCopyWithImpl(this._self, this._then);

  final _CartLine _self;
  final $Res Function(_CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? optionId = freezed,Object? nameAr = null,Object? nameEn = null,Object? optionNameAr = freezed,Object? optionNameEn = freezed,Object? unitPrice = null,Object? imageUrl = freezed,Object? quantity = null,}) {
  return _then(_CartLine(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String?,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,optionNameAr: freezed == optionNameAr ? _self.optionNameAr : optionNameAr // ignore: cast_nullable_to_non_nullable
as String?,optionNameEn: freezed == optionNameEn ? _self.optionNameEn : optionNameEn // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
