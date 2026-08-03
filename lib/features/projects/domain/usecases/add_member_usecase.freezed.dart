// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_member_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddMembersParams {

 ProjectEntity get project; String get email; ProjectRole get role; String get requestedByUserId;
/// Create a copy of AddMembersParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddMembersParamsCopyWith<AddMembersParams> get copyWith => _$AddMembersParamsCopyWithImpl<AddMembersParams>(this as AddMembersParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddMembersParams&&(identical(other.project, project) || other.project == project)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,email,role,requestedByUserId);

@override
String toString() {
  return 'AddMembersParams(project: $project, email: $email, role: $role, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class $AddMembersParamsCopyWith<$Res>  {
  factory $AddMembersParamsCopyWith(AddMembersParams value, $Res Function(AddMembersParams) _then) = _$AddMembersParamsCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project, String email, ProjectRole role, String requestedByUserId
});


$ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class _$AddMembersParamsCopyWithImpl<$Res>
    implements $AddMembersParamsCopyWith<$Res> {
  _$AddMembersParamsCopyWithImpl(this._self, this._then);

  final AddMembersParams _self;
  final $Res Function(AddMembersParams) _then;

/// Create a copy of AddMembersParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? project = null,Object? email = null,Object? role = null,Object? requestedByUserId = null,}) {
  return _then(_self.copyWith(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ProjectRole,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of AddMembersParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddMembersParams].
extension AddMembersParamsPatterns on AddMembersParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddMembersParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddMembersParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddMembersParams value)  $default,){
final _that = this;
switch (_that) {
case _AddMembersParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddMembersParams value)?  $default,){
final _that = this;
switch (_that) {
case _AddMembersParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProjectEntity project,  String email,  ProjectRole role,  String requestedByUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddMembersParams() when $default != null:
return $default(_that.project,_that.email,_that.role,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProjectEntity project,  String email,  ProjectRole role,  String requestedByUserId)  $default,) {final _that = this;
switch (_that) {
case _AddMembersParams():
return $default(_that.project,_that.email,_that.role,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProjectEntity project,  String email,  ProjectRole role,  String requestedByUserId)?  $default,) {final _that = this;
switch (_that) {
case _AddMembersParams() when $default != null:
return $default(_that.project,_that.email,_that.role,_that.requestedByUserId);case _:
  return null;

}
}

}

/// @nodoc


class _AddMembersParams implements AddMembersParams {
  const _AddMembersParams({required this.project, required this.email, this.role = ProjectRole.member, required this.requestedByUserId});
  

@override final  ProjectEntity project;
@override final  String email;
@override@JsonKey() final  ProjectRole role;
@override final  String requestedByUserId;

/// Create a copy of AddMembersParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddMembersParamsCopyWith<_AddMembersParams> get copyWith => __$AddMembersParamsCopyWithImpl<_AddMembersParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddMembersParams&&(identical(other.project, project) || other.project == project)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,email,role,requestedByUserId);

@override
String toString() {
  return 'AddMembersParams(project: $project, email: $email, role: $role, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class _$AddMembersParamsCopyWith<$Res> implements $AddMembersParamsCopyWith<$Res> {
  factory _$AddMembersParamsCopyWith(_AddMembersParams value, $Res Function(_AddMembersParams) _then) = __$AddMembersParamsCopyWithImpl;
@override @useResult
$Res call({
 ProjectEntity project, String email, ProjectRole role, String requestedByUserId
});


@override $ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class __$AddMembersParamsCopyWithImpl<$Res>
    implements _$AddMembersParamsCopyWith<$Res> {
  __$AddMembersParamsCopyWithImpl(this._self, this._then);

  final _AddMembersParams _self;
  final $Res Function(_AddMembersParams) _then;

/// Create a copy of AddMembersParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? project = null,Object? email = null,Object? role = null,Object? requestedByUserId = null,}) {
  return _then(_AddMembersParams(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ProjectRole,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AddMembersParams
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
