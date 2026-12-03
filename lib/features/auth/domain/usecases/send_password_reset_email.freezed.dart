// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_password_reset_email.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SendPasswordResetEmailParams {

 Email get email;
/// Create a copy of SendPasswordResetEmailParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendPasswordResetEmailParamsCopyWith<SendPasswordResetEmailParams> get copyWith => _$SendPasswordResetEmailParamsCopyWithImpl<SendPasswordResetEmailParams>(this as SendPasswordResetEmailParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendPasswordResetEmailParams&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'SendPasswordResetEmailParams(email: $email)';
}


}

/// @nodoc
abstract mixin class $SendPasswordResetEmailParamsCopyWith<$Res>  {
  factory $SendPasswordResetEmailParamsCopyWith(SendPasswordResetEmailParams value, $Res Function(SendPasswordResetEmailParams) _then) = _$SendPasswordResetEmailParamsCopyWithImpl;
@useResult
$Res call({
 Email email
});




}
/// @nodoc
class _$SendPasswordResetEmailParamsCopyWithImpl<$Res>
    implements $SendPasswordResetEmailParamsCopyWith<$Res> {
  _$SendPasswordResetEmailParamsCopyWithImpl(this._self, this._then);

  final SendPasswordResetEmailParams _self;
  final $Res Function(SendPasswordResetEmailParams) _then;

/// Create a copy of SendPasswordResetEmailParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,
  ));
}

}


/// Adds pattern-matching-related methods to [SendPasswordResetEmailParams].
extension SendPasswordResetEmailParamsPatterns on SendPasswordResetEmailParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SendPasswordResetEmailParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendPasswordResetEmailParams value)  $default,){
final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendPasswordResetEmailParams value)?  $default,){
final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Email email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams() when $default != null:
return $default(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Email email)  $default,) {final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams():
return $default(_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Email email)?  $default,) {final _that = this;
switch (_that) {
case _SendPasswordResetEmailParams() when $default != null:
return $default(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _SendPasswordResetEmailParams implements SendPasswordResetEmailParams {
  const _SendPasswordResetEmailParams({required this.email});
  

@override final  Email email;

/// Create a copy of SendPasswordResetEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendPasswordResetEmailParamsCopyWith<_SendPasswordResetEmailParams> get copyWith => __$SendPasswordResetEmailParamsCopyWithImpl<_SendPasswordResetEmailParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendPasswordResetEmailParams&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'SendPasswordResetEmailParams(email: $email)';
}


}

/// @nodoc
abstract mixin class _$SendPasswordResetEmailParamsCopyWith<$Res> implements $SendPasswordResetEmailParamsCopyWith<$Res> {
  factory _$SendPasswordResetEmailParamsCopyWith(_SendPasswordResetEmailParams value, $Res Function(_SendPasswordResetEmailParams) _then) = __$SendPasswordResetEmailParamsCopyWithImpl;
@override @useResult
$Res call({
 Email email
});




}
/// @nodoc
class __$SendPasswordResetEmailParamsCopyWithImpl<$Res>
    implements _$SendPasswordResetEmailParamsCopyWith<$Res> {
  __$SendPasswordResetEmailParamsCopyWithImpl(this._self, this._then);

  final _SendPasswordResetEmailParams _self;
  final $Res Function(_SendPasswordResetEmailParams) _then;

/// Create a copy of SendPasswordResetEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_SendPasswordResetEmailParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,
  ));
}


}

// dart format on
