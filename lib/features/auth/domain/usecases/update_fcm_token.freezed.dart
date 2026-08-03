// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_fcm_token.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateFCMParams {

 String get userId; String get token;
/// Create a copy of UpdateFCMParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateFCMParamsCopyWith<UpdateFCMParams> get copyWith => _$UpdateFCMParamsCopyWithImpl<UpdateFCMParams>(this as UpdateFCMParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateFCMParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,userId,token);

@override
String toString() {
  return 'UpdateFCMParams(userId: $userId, token: $token)';
}


}

/// @nodoc
abstract mixin class $UpdateFCMParamsCopyWith<$Res>  {
  factory $UpdateFCMParamsCopyWith(UpdateFCMParams value, $Res Function(UpdateFCMParams) _then) = _$UpdateFCMParamsCopyWithImpl;
@useResult
$Res call({
 String userId, String token
});




}
/// @nodoc
class _$UpdateFCMParamsCopyWithImpl<$Res>
    implements $UpdateFCMParamsCopyWith<$Res> {
  _$UpdateFCMParamsCopyWithImpl(this._self, this._then);

  final UpdateFCMParams _self;
  final $Res Function(UpdateFCMParams) _then;

/// Create a copy of UpdateFCMParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? token = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateFCMParams].
extension UpdateFCMParamsPatterns on UpdateFCMParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateFCMParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateFCMParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateFCMParams value)  $default,){
final _that = this;
switch (_that) {
case _UpdateFCMParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateFCMParams value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateFCMParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateFCMParams() when $default != null:
return $default(_that.userId,_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String token)  $default,) {final _that = this;
switch (_that) {
case _UpdateFCMParams():
return $default(_that.userId,_that.token);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String token)?  $default,) {final _that = this;
switch (_that) {
case _UpdateFCMParams() when $default != null:
return $default(_that.userId,_that.token);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateFCMParams implements UpdateFCMParams {
  const _UpdateFCMParams({required this.userId, required this.token});
  

@override final  String userId;
@override final  String token;

/// Create a copy of UpdateFCMParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateFCMParamsCopyWith<_UpdateFCMParams> get copyWith => __$UpdateFCMParamsCopyWithImpl<_UpdateFCMParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateFCMParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,userId,token);

@override
String toString() {
  return 'UpdateFCMParams(userId: $userId, token: $token)';
}


}

/// @nodoc
abstract mixin class _$UpdateFCMParamsCopyWith<$Res> implements $UpdateFCMParamsCopyWith<$Res> {
  factory _$UpdateFCMParamsCopyWith(_UpdateFCMParams value, $Res Function(_UpdateFCMParams) _then) = __$UpdateFCMParamsCopyWithImpl;
@override @useResult
$Res call({
 String userId, String token
});




}
/// @nodoc
class __$UpdateFCMParamsCopyWithImpl<$Res>
    implements _$UpdateFCMParamsCopyWith<$Res> {
  __$UpdateFCMParamsCopyWithImpl(this._self, this._then);

  final _UpdateFCMParams _self;
  final $Res Function(_UpdateFCMParams) _then;

/// Create a copy of UpdateFCMParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? token = null,}) {
  return _then(_UpdateFCMParams(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
