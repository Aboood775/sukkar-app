// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offers_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfferWithProducts {

 Offer get offer; List<Product> get products;
/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferWithProductsCopyWith<OfferWithProducts> get copyWith => _$OfferWithProductsCopyWithImpl<OfferWithProducts>(this as OfferWithProducts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OfferWithProducts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferWithProducts&&(identical(other.offer, _this.offer) || other.offer == _this.offer)&&const DeepCollectionEquality().equals(other.products, _this.products));
}


@override
int get hashCode {
  final _this = this as OfferWithProducts;
  return Object.hash(runtimeType,_this.offer,const DeepCollectionEquality().hash(_this.products));
}

@override
String toString() {
  final _this = this as OfferWithProducts;
  return 'OfferWithProducts(offer: ${_this.offer}, products: ${_this.products})';
}


}

/// @nodoc
abstract mixin class $OfferWithProductsCopyWith<$Res>  {
  factory $OfferWithProductsCopyWith(OfferWithProducts value, $Res Function(OfferWithProducts) _then) = _$OfferWithProductsCopyWithImpl;
@useResult
$Res call({
 Offer offer, List<Product> products
});


$OfferCopyWith<$Res> get offer;

}
/// @nodoc
class _$OfferWithProductsCopyWithImpl<$Res>
    implements $OfferWithProductsCopyWith<$Res> {
  _$OfferWithProductsCopyWithImpl(this._self, this._then);

  final OfferWithProducts _self;
  final $Res Function(OfferWithProducts) _then;

/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offer = null,Object? products = null,}) {
  return _then(OfferWithProducts(
offer: null == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as Offer,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,
  ));
}
/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferCopyWith<$Res> get offer {
  
  return $OfferCopyWith<$Res>(_self.offer, (value) {
    return _then(_self.copyWith(offer: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfferWithProducts].
extension OfferWithProductsPatterns on OfferWithProducts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferWithProducts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferWithProducts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferWithProducts value)  $default,){
final _that = this;
switch (_that) {
case _OfferWithProducts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferWithProducts value)?  $default,){
final _that = this;
switch (_that) {
case _OfferWithProducts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Offer offer,  List<Product> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferWithProducts() when $default != null:
return $default(_that.offer,_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Offer offer,  List<Product> products)  $default,) {final _that = this;
switch (_that) {
case _OfferWithProducts():
return $default(_that.offer,_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Offer offer,  List<Product> products)?  $default,) {final _that = this;
switch (_that) {
case _OfferWithProducts() when $default != null:
return $default(_that.offer,_that.products);case _:
  return null;

}
}

}

/// @nodoc


class _OfferWithProducts implements OfferWithProducts {
  const _OfferWithProducts({required this.offer,  List<Product> products = const <Product>[]}): _products = products;
  

@override final  Offer offer;
 final  List<Product> _products;
@override@JsonKey() List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferWithProductsCopyWith<_OfferWithProducts> get copyWith => __$OfferWithProductsCopyWithImpl<_OfferWithProducts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferWithProducts&&(identical(other.offer, offer) || other.offer == offer)&&const DeepCollectionEquality().equals(other.products, _products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,offer,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'OfferWithProducts(offer: $offer, products: $products)';
}


}

/// @nodoc
abstract mixin class _$OfferWithProductsCopyWith<$Res> implements $OfferWithProductsCopyWith<$Res> {
  factory _$OfferWithProductsCopyWith(_OfferWithProducts value, $Res Function(_OfferWithProducts) _then) = __$OfferWithProductsCopyWithImpl;
@override @useResult
$Res call({
 Offer offer, List<Product> products
});


@override $OfferCopyWith<$Res> get offer;

}
/// @nodoc
class __$OfferWithProductsCopyWithImpl<$Res>
    implements _$OfferWithProductsCopyWith<$Res> {
  __$OfferWithProductsCopyWithImpl(this._self, this._then);

  final _OfferWithProducts _self;
  final $Res Function(_OfferWithProducts) _then;

/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offer = null,Object? products = null,}) {
  return _then(_OfferWithProducts(
offer: null == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as Offer,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,
  ));
}

/// Create a copy of OfferWithProducts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferCopyWith<$Res> get offer {
  
  return $OfferCopyWith<$Res>(_self.offer, (value) {
    return _then(_self.copyWith(offer: value));
  });
}
}

// dart format on
