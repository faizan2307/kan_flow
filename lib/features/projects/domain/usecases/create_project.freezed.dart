// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateProjectUseCaseParams {

 String get name; String? get description; String get colorHex; String get ownerId; String get ownerName; String get ownerEmail; String? get ownerPhotoUrl;
/// Create a copy of CreateProjectUseCaseParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProjectUseCaseParamsCopyWith<CreateProjectUseCaseParams> get copyWith => _$CreateProjectUseCaseParamsCopyWithImpl<CreateProjectUseCaseParams>(this as CreateProjectUseCaseParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProjectUseCaseParams&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.ownerEmail, ownerEmail) || other.ownerEmail == ownerEmail)&&(identical(other.ownerPhotoUrl, ownerPhotoUrl) || other.ownerPhotoUrl == ownerPhotoUrl));
}


@override
int get hashCode => Object.hash(runtimeType,name,description,colorHex,ownerId,ownerName,ownerEmail,ownerPhotoUrl);

@override
String toString() {
  return 'CreateProjectUseCaseParams(name: $name, description: $description, colorHex: $colorHex, ownerId: $ownerId, ownerName: $ownerName, ownerEmail: $ownerEmail, ownerPhotoUrl: $ownerPhotoUrl)';
}


}

/// @nodoc
abstract mixin class $CreateProjectUseCaseParamsCopyWith<$Res>  {
  factory $CreateProjectUseCaseParamsCopyWith(CreateProjectUseCaseParams value, $Res Function(CreateProjectUseCaseParams) _then) = _$CreateProjectUseCaseParamsCopyWithImpl;
@useResult
$Res call({
 String name, String? description, String colorHex, String ownerId, String ownerName, String ownerEmail, String? ownerPhotoUrl
});




}
/// @nodoc
class _$CreateProjectUseCaseParamsCopyWithImpl<$Res>
    implements $CreateProjectUseCaseParamsCopyWith<$Res> {
  _$CreateProjectUseCaseParamsCopyWithImpl(this._self, this._then);

  final CreateProjectUseCaseParams _self;
  final $Res Function(CreateProjectUseCaseParams) _then;

/// Create a copy of CreateProjectUseCaseParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? colorHex = null,Object? ownerId = null,Object? ownerName = null,Object? ownerEmail = null,Object? ownerPhotoUrl = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,ownerEmail: null == ownerEmail ? _self.ownerEmail : ownerEmail // ignore: cast_nullable_to_non_nullable
as String,ownerPhotoUrl: freezed == ownerPhotoUrl ? _self.ownerPhotoUrl : ownerPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProjectUseCaseParams].
extension CreateProjectUseCaseParamsPatterns on CreateProjectUseCaseParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProjectUseCaseParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProjectUseCaseParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProjectUseCaseParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  String colorHex,  String ownerId,  String ownerName,  String ownerEmail,  String? ownerPhotoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams() when $default != null:
return $default(_that.name,_that.description,_that.colorHex,_that.ownerId,_that.ownerName,_that.ownerEmail,_that.ownerPhotoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  String colorHex,  String ownerId,  String ownerName,  String ownerEmail,  String? ownerPhotoUrl)  $default,) {final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams():
return $default(_that.name,_that.description,_that.colorHex,_that.ownerId,_that.ownerName,_that.ownerEmail,_that.ownerPhotoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  String colorHex,  String ownerId,  String ownerName,  String ownerEmail,  String? ownerPhotoUrl)?  $default,) {final _that = this;
switch (_that) {
case _CreateProjectUseCaseParams() when $default != null:
return $default(_that.name,_that.description,_that.colorHex,_that.ownerId,_that.ownerName,_that.ownerEmail,_that.ownerPhotoUrl);case _:
  return null;

}
}

}

/// @nodoc


class _CreateProjectUseCaseParams implements CreateProjectUseCaseParams {
  const _CreateProjectUseCaseParams({required this.name, this.description, this.colorHex = '#6366F1', required this.ownerId, required this.ownerName, required this.ownerEmail, this.ownerPhotoUrl});
  

@override final  String name;
@override final  String? description;
@override@JsonKey() final  String colorHex;
@override final  String ownerId;
@override final  String ownerName;
@override final  String ownerEmail;
@override final  String? ownerPhotoUrl;

/// Create a copy of CreateProjectUseCaseParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProjectUseCaseParamsCopyWith<_CreateProjectUseCaseParams> get copyWith => __$CreateProjectUseCaseParamsCopyWithImpl<_CreateProjectUseCaseParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProjectUseCaseParams&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.ownerEmail, ownerEmail) || other.ownerEmail == ownerEmail)&&(identical(other.ownerPhotoUrl, ownerPhotoUrl) || other.ownerPhotoUrl == ownerPhotoUrl));
}


@override
int get hashCode => Object.hash(runtimeType,name,description,colorHex,ownerId,ownerName,ownerEmail,ownerPhotoUrl);

@override
String toString() {
  return 'CreateProjectUseCaseParams(name: $name, description: $description, colorHex: $colorHex, ownerId: $ownerId, ownerName: $ownerName, ownerEmail: $ownerEmail, ownerPhotoUrl: $ownerPhotoUrl)';
}


}

/// @nodoc
abstract mixin class _$CreateProjectUseCaseParamsCopyWith<$Res> implements $CreateProjectUseCaseParamsCopyWith<$Res> {
  factory _$CreateProjectUseCaseParamsCopyWith(_CreateProjectUseCaseParams value, $Res Function(_CreateProjectUseCaseParams) _then) = __$CreateProjectUseCaseParamsCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, String colorHex, String ownerId, String ownerName, String ownerEmail, String? ownerPhotoUrl
});




}
/// @nodoc
class __$CreateProjectUseCaseParamsCopyWithImpl<$Res>
    implements _$CreateProjectUseCaseParamsCopyWith<$Res> {
  __$CreateProjectUseCaseParamsCopyWithImpl(this._self, this._then);

  final _CreateProjectUseCaseParams _self;
  final $Res Function(_CreateProjectUseCaseParams) _then;

/// Create a copy of CreateProjectUseCaseParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? colorHex = null,Object? ownerId = null,Object? ownerName = null,Object? ownerEmail = null,Object? ownerPhotoUrl = freezed,}) {
  return _then(_CreateProjectUseCaseParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,ownerEmail: null == ownerEmail ? _self.ownerEmail : ownerEmail // ignore: cast_nullable_to_non_nullable
as String,ownerPhotoUrl: freezed == ownerPhotoUrl ? _self.ownerPhotoUrl : ownerPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
