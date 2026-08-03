// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in_with_email.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignInWithEmailParams implements DiagnosticableTreeMixin {

 Email get email; Password get password;
/// Create a copy of SignInWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInWithEmailParamsCopyWith<SignInWithEmailParams> get copyWith => _$SignInWithEmailParamsCopyWithImpl<SignInWithEmailParams>(this as SignInWithEmailParams, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SignInWithEmailParams'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInWithEmailParams&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SignInWithEmailParams(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $SignInWithEmailParamsCopyWith<$Res>  {
  factory $SignInWithEmailParamsCopyWith(SignInWithEmailParams value, $Res Function(SignInWithEmailParams) _then) = _$SignInWithEmailParamsCopyWithImpl;
@useResult
$Res call({
 Email email, Password password
});




}
/// @nodoc
class _$SignInWithEmailParamsCopyWithImpl<$Res>
    implements $SignInWithEmailParamsCopyWith<$Res> {
  _$SignInWithEmailParamsCopyWithImpl(this._self, this._then);

  final SignInWithEmailParams _self;
  final $Res Function(SignInWithEmailParams) _then;

/// Create a copy of SignInWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password,
  ));
}

}


/// Adds pattern-matching-related methods to [SignInWithEmailParams].
extension SignInWithEmailParamsPatterns on SignInWithEmailParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignInWithEmailParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignInWithEmailParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignInWithEmailParams value)  $default,){
final _that = this;
switch (_that) {
case _SignInWithEmailParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignInWithEmailParams value)?  $default,){
final _that = this;
switch (_that) {
case _SignInWithEmailParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Email email,  Password password)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignInWithEmailParams() when $default != null:
return $default(_that.email,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Email email,  Password password)  $default,) {final _that = this;
switch (_that) {
case _SignInWithEmailParams():
return $default(_that.email,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Email email,  Password password)?  $default,) {final _that = this;
switch (_that) {
case _SignInWithEmailParams() when $default != null:
return $default(_that.email,_that.password);case _:
  return null;

}
}

}

/// @nodoc


class _SignInWithEmailParams with DiagnosticableTreeMixin implements SignInWithEmailParams {
  const _SignInWithEmailParams({required this.email, required this.password});
  

@override final  Email email;
@override final  Password password;

/// Create a copy of SignInWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInWithEmailParamsCopyWith<_SignInWithEmailParams> get copyWith => __$SignInWithEmailParamsCopyWithImpl<_SignInWithEmailParams>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SignInWithEmailParams'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithEmailParams&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SignInWithEmailParams(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$SignInWithEmailParamsCopyWith<$Res> implements $SignInWithEmailParamsCopyWith<$Res> {
  factory _$SignInWithEmailParamsCopyWith(_SignInWithEmailParams value, $Res Function(_SignInWithEmailParams) _then) = __$SignInWithEmailParamsCopyWithImpl;
@override @useResult
$Res call({
 Email email, Password password
});




}
/// @nodoc
class __$SignInWithEmailParamsCopyWithImpl<$Res>
    implements _$SignInWithEmailParamsCopyWith<$Res> {
  __$SignInWithEmailParamsCopyWithImpl(this._self, this._then);

  final _SignInWithEmailParams _self;
  final $Res Function(_SignInWithEmailParams) _then;

/// Create a copy of SignInWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(_SignInWithEmailParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password,
  ));
}


}

// dart format on
