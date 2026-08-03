// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_with_email.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpWithEmailParams implements DiagnosticableTreeMixin {

 Email get email; Password get password; String get name;
/// Create a copy of SignUpWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpWithEmailParamsCopyWith<SignUpWithEmailParams> get copyWith => _$SignUpWithEmailParamsCopyWithImpl<SignUpWithEmailParams>(this as SignUpWithEmailParams, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SignUpWithEmailParams'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpWithEmailParams&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SignUpWithEmailParams(email: $email, password: $password, name: $name)';
}


}

/// @nodoc
abstract mixin class $SignUpWithEmailParamsCopyWith<$Res>  {
  factory $SignUpWithEmailParamsCopyWith(SignUpWithEmailParams value, $Res Function(SignUpWithEmailParams) _then) = _$SignUpWithEmailParamsCopyWithImpl;
@useResult
$Res call({
 Email email, Password password, String name
});




}
/// @nodoc
class _$SignUpWithEmailParamsCopyWithImpl<$Res>
    implements $SignUpWithEmailParamsCopyWith<$Res> {
  _$SignUpWithEmailParamsCopyWithImpl(this._self, this._then);

  final SignUpWithEmailParams _self;
  final $Res Function(SignUpWithEmailParams) _then;

/// Create a copy of SignUpWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,Object? name = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SignUpWithEmailParams].
extension SignUpWithEmailParamsPatterns on SignUpWithEmailParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpWithEmailParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpWithEmailParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpWithEmailParams value)  $default,){
final _that = this;
switch (_that) {
case _SignUpWithEmailParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpWithEmailParams value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpWithEmailParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Email email,  Password password,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpWithEmailParams() when $default != null:
return $default(_that.email,_that.password,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Email email,  Password password,  String name)  $default,) {final _that = this;
switch (_that) {
case _SignUpWithEmailParams():
return $default(_that.email,_that.password,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Email email,  Password password,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SignUpWithEmailParams() when $default != null:
return $default(_that.email,_that.password,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpWithEmailParams with DiagnosticableTreeMixin implements SignUpWithEmailParams {
  const _SignUpWithEmailParams({required this.email, required this.password, required this.name});
  

@override final  Email email;
@override final  Password password;
@override final  String name;

/// Create a copy of SignUpWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpWithEmailParamsCopyWith<_SignUpWithEmailParams> get copyWith => __$SignUpWithEmailParamsCopyWithImpl<_SignUpWithEmailParams>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'SignUpWithEmailParams'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpWithEmailParams&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'SignUpWithEmailParams(email: $email, password: $password, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SignUpWithEmailParamsCopyWith<$Res> implements $SignUpWithEmailParamsCopyWith<$Res> {
  factory _$SignUpWithEmailParamsCopyWith(_SignUpWithEmailParams value, $Res Function(_SignUpWithEmailParams) _then) = __$SignUpWithEmailParamsCopyWithImpl;
@override @useResult
$Res call({
 Email email, Password password, String name
});




}
/// @nodoc
class __$SignUpWithEmailParamsCopyWithImpl<$Res>
    implements _$SignUpWithEmailParamsCopyWith<$Res> {
  __$SignUpWithEmailParamsCopyWithImpl(this._self, this._then);

  final _SignUpWithEmailParams _self;
  final $Res Function(_SignUpWithEmailParams) _then;

/// Create a copy of SignUpWithEmailParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? name = null,}) {
  return _then(_SignUpWithEmailParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as Email,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
