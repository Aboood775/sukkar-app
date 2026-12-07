// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutFormState {

 OrderType get type; String? get branchId; String get address; String get notes;
/// Create a copy of CheckoutFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutFormStateCopyWith<CheckoutFormState> get copyWith => _$CheckoutFormStateCopyWithImpl<CheckoutFormState>(this as CheckoutFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutFormState&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}


@override
int get hashCode {
  final _this = this as CheckoutFormState;
  return Object.hash(runtimeType,_this.type,_this.branchId,_this.address,_this.notes);
}

@override
String toString() {
  final _this = this as CheckoutFormState;
  return 'CheckoutFormState(type: ${_this.type}, branchId: ${_this.branchId}, address: ${_this.address}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $CheckoutFormStateCopyWith<$Res>  {
  factory $CheckoutFormStateCopyWith(CheckoutFormState value, $Res Function(CheckoutFormState) _then) = _$CheckoutFormStateCopyWithImpl;
@useResult
$Res call({
 OrderType type, String? branchId, String address, String notes
});




}
/// @nodoc
class _$CheckoutFormStateCopyWithImpl<$Res>
    implements $CheckoutFormStateCopyWith<$Res> {
  _$CheckoutFormStateCopyWithImpl(this._self, this._then);

  final CheckoutFormState _self;
  final $Res Function(CheckoutFormState) _then;

/// Create a copy of CheckoutFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? branchId = freezed,Object? address = null,Object? notes = null,}) {
  return _then(CheckoutFormState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrderType,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutFormState].
extension CheckoutFormStatePatterns on CheckoutFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutFormState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutFormState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderType type,  String? branchId,  String address,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutFormState() when $default != null:
return $default(_that.type,_that.branchId,_that.address,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderType type,  String? branchId,  String address,  String notes)  $default,) {final _that = this;
switch (_that) {
case _CheckoutFormState():
return $default(_that.type,_that.branchId,_that.address,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderType type,  String? branchId,  String address,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutFormState() when $default != null:
return $default(_that.type,_that.branchId,_that.address,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutFormState extends CheckoutFormState {
  const _CheckoutFormState({this.type = OrderType.delivery, this.branchId, this.address = '', this.notes = ''}): super._();
  

@override@JsonKey() final  OrderType type;
@override final  String? branchId;
@override@JsonKey() final  String address;
@override@JsonKey() final  String notes;

/// Create a copy of CheckoutFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutFormStateCopyWith<_CheckoutFormState> get copyWith => __$CheckoutFormStateCopyWithImpl<_CheckoutFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutFormState&&(identical(other.type, type) || other.type == type)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.address, address) || other.address == address)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,branchId,address,notes);
}

@override
String toString() {
    return 'CheckoutFormState(type: $type, branchId: $branchId, address: $address, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$CheckoutFormStateCopyWith<$Res> implements $CheckoutFormStateCopyWith<$Res> {
  factory _$CheckoutFormStateCopyWith(_CheckoutFormState value, $Res Function(_CheckoutFormState) _then) = __$CheckoutFormStateCopyWithImpl;
@override @useResult
$Res call({
 OrderType type, String? branchId, String address, String notes
});




}
/// @nodoc
class __$CheckoutFormStateCopyWithImpl<$Res>
    implements _$CheckoutFormStateCopyWith<$Res> {
  __$CheckoutFormStateCopyWithImpl(this._self, this._then);

  final _CheckoutFormState _self;
  final $Res Function(_CheckoutFormState) _then;

/// Create a copy of CheckoutFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? branchId = freezed,Object? address = null,Object? notes = null,}) {
  return _then(_CheckoutFormState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrderType,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
