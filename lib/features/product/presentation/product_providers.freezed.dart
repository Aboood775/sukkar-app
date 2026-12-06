// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductSelectionState {

 ProductOption? get option; int get quantity;
/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSelectionStateCopyWith<ProductSelectionState> get copyWith => _$ProductSelectionStateCopyWithImpl<ProductSelectionState>(this as ProductSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSelectionState&&(identical(other.option, _this.option) || other.option == _this.option)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as ProductSelectionState;
  return Object.hash(runtimeType,_this.option,_this.quantity);
}

@override
String toString() {
  final _this = this as ProductSelectionState;
  return 'ProductSelectionState(option: ${_this.option}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ProductSelectionStateCopyWith<$Res>  {
  factory $ProductSelectionStateCopyWith(ProductSelectionState value, $Res Function(ProductSelectionState) _then) = _$ProductSelectionStateCopyWithImpl;
@useResult
$Res call({
 ProductOption? option, int quantity
});


$ProductOptionCopyWith<$Res>? get option;

}
/// @nodoc
class _$ProductSelectionStateCopyWithImpl<$Res>
    implements $ProductSelectionStateCopyWith<$Res> {
  _$ProductSelectionStateCopyWithImpl(this._self, this._then);

  final ProductSelectionState _self;
  final $Res Function(ProductSelectionState) _then;

/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? option = freezed,Object? quantity = null,}) {
  return _then(ProductSelectionState(
option: freezed == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as ProductOption?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductOptionCopyWith<$Res>? get option {
    if (_self.option == null) {
    return null;
  }

  return $ProductOptionCopyWith<$Res>(_self.option!, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductSelectionState].
extension ProductSelectionStatePatterns on ProductSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _ProductSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductOption? option,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSelectionState() when $default != null:
return $default(_that.option,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductOption? option,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _ProductSelectionState():
return $default(_that.option,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductOption? option,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductSelectionState() when $default != null:
return $default(_that.option,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _ProductSelectionState extends ProductSelectionState {
  const _ProductSelectionState({this.option, this.quantity = 1}): super._();
  

@override final  ProductOption? option;
@override@JsonKey() final  int quantity;

/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSelectionStateCopyWith<_ProductSelectionState> get copyWith => __$ProductSelectionStateCopyWithImpl<_ProductSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSelectionState&&(identical(other.option, option) || other.option == option)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,option,quantity);
}

@override
String toString() {
    return 'ProductSelectionState(option: $option, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ProductSelectionStateCopyWith<$Res> implements $ProductSelectionStateCopyWith<$Res> {
  factory _$ProductSelectionStateCopyWith(_ProductSelectionState value, $Res Function(_ProductSelectionState) _then) = __$ProductSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 ProductOption? option, int quantity
});


@override $ProductOptionCopyWith<$Res>? get option;

}
/// @nodoc
class __$ProductSelectionStateCopyWithImpl<$Res>
    implements _$ProductSelectionStateCopyWith<$Res> {
  __$ProductSelectionStateCopyWithImpl(this._self, this._then);

  final _ProductSelectionState _self;
  final $Res Function(_ProductSelectionState) _then;

/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? option = freezed,Object? quantity = null,}) {
  return _then(_ProductSelectionState(
option: freezed == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as ProductOption?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ProductSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductOptionCopyWith<$Res>? get option {
    if (_self.option == null) {
    return null;
  }

  return $ProductOptionCopyWith<$Res>(_self.option!, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}

// dart format on
