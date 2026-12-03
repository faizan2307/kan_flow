// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateProjectParams {

 ProjectEntity get project; String get name; String? get description; String get colorHex; String get requestedByUserId;
/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProjectParamsCopyWith<UpdateProjectParams> get copyWith => _$UpdateProjectParamsCopyWithImpl<UpdateProjectParams>(this as UpdateProjectParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProjectParams&&(identical(other.project, project) || other.project == project)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,name,description,colorHex,requestedByUserId);

@override
String toString() {
  return 'UpdateProjectParams(project: $project, name: $name, description: $description, colorHex: $colorHex, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class $UpdateProjectParamsCopyWith<$Res>  {
  factory $UpdateProjectParamsCopyWith(UpdateProjectParams value, $Res Function(UpdateProjectParams) _then) = _$UpdateProjectParamsCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project, String name, String? description, String colorHex, String requestedByUserId
});


$ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class _$UpdateProjectParamsCopyWithImpl<$Res>
    implements $UpdateProjectParamsCopyWith<$Res> {
  _$UpdateProjectParamsCopyWithImpl(this._self, this._then);

  final UpdateProjectParams _self;
  final $Res Function(UpdateProjectParams) _then;

/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? project = null,Object? name = null,Object? description = freezed,Object? colorHex = null,Object? requestedByUserId = null,}) {
  return _then(_self.copyWith(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdateProjectParams].
extension UpdateProjectParamsPatterns on UpdateProjectParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProjectParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProjectParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProjectParams value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProjectParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProjectParams value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProjectParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProjectEntity project,  String name,  String? description,  String colorHex,  String requestedByUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProjectParams() when $default != null:
return $default(_that.project,_that.name,_that.description,_that.colorHex,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProjectEntity project,  String name,  String? description,  String colorHex,  String requestedByUserId)  $default,) {final _that = this;
switch (_that) {
case _UpdateProjectParams():
return $default(_that.project,_that.name,_that.description,_that.colorHex,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProjectEntity project,  String name,  String? description,  String colorHex,  String requestedByUserId)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProjectParams() when $default != null:
return $default(_that.project,_that.name,_that.description,_that.colorHex,_that.requestedByUserId);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateProjectParams implements UpdateProjectParams {
  const _UpdateProjectParams({required this.project, required this.name, this.description, required this.colorHex, required this.requestedByUserId});
  

@override final  ProjectEntity project;
@override final  String name;
@override final  String? description;
@override final  String colorHex;
@override final  String requestedByUserId;

/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProjectParamsCopyWith<_UpdateProjectParams> get copyWith => __$UpdateProjectParamsCopyWithImpl<_UpdateProjectParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProjectParams&&(identical(other.project, project) || other.project == project)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,name,description,colorHex,requestedByUserId);

@override
String toString() {
  return 'UpdateProjectParams(project: $project, name: $name, description: $description, colorHex: $colorHex, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class _$UpdateProjectParamsCopyWith<$Res> implements $UpdateProjectParamsCopyWith<$Res> {
  factory _$UpdateProjectParamsCopyWith(_UpdateProjectParams value, $Res Function(_UpdateProjectParams) _then) = __$UpdateProjectParamsCopyWithImpl;
@override @useResult
$Res call({
 ProjectEntity project, String name, String? description, String colorHex, String requestedByUserId
});


@override $ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class __$UpdateProjectParamsCopyWithImpl<$Res>
    implements _$UpdateProjectParamsCopyWith<$Res> {
  __$UpdateProjectParamsCopyWithImpl(this._self, this._then);

  final _UpdateProjectParams _self;
  final $Res Function(_UpdateProjectParams) _then;

/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? project = null,Object? name = null,Object? description = freezed,Object? colorHex = null,Object? requestedByUserId = null,}) {
  return _then(_UpdateProjectParams(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of UpdateProjectParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

// dart format on
