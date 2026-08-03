// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeleteProjectParams {

 ProjectEntity get project; String get requestedByUserId;
/// Create a copy of DeleteProjectParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteProjectParamsCopyWith<DeleteProjectParams> get copyWith => _$DeleteProjectParamsCopyWithImpl<DeleteProjectParams>(this as DeleteProjectParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteProjectParams&&(identical(other.project, project) || other.project == project)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,requestedByUserId);

@override
String toString() {
  return 'DeleteProjectParams(project: $project, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class $DeleteProjectParamsCopyWith<$Res>  {
  factory $DeleteProjectParamsCopyWith(DeleteProjectParams value, $Res Function(DeleteProjectParams) _then) = _$DeleteProjectParamsCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project, String requestedByUserId
});


$ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class _$DeleteProjectParamsCopyWithImpl<$Res>
    implements $DeleteProjectParamsCopyWith<$Res> {
  _$DeleteProjectParamsCopyWithImpl(this._self, this._then);

  final DeleteProjectParams _self;
  final $Res Function(DeleteProjectParams) _then;

/// Create a copy of DeleteProjectParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? project = null,Object? requestedByUserId = null,}) {
  return _then(_self.copyWith(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of DeleteProjectParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeleteProjectParams].
extension DeleteProjectParamsPatterns on DeleteProjectParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeleteProjectParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeleteProjectParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeleteProjectParams value)  $default,){
final _that = this;
switch (_that) {
case _DeleteProjectParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeleteProjectParams value)?  $default,){
final _that = this;
switch (_that) {
case _DeleteProjectParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProjectEntity project,  String requestedByUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeleteProjectParams() when $default != null:
return $default(_that.project,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProjectEntity project,  String requestedByUserId)  $default,) {final _that = this;
switch (_that) {
case _DeleteProjectParams():
return $default(_that.project,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProjectEntity project,  String requestedByUserId)?  $default,) {final _that = this;
switch (_that) {
case _DeleteProjectParams() when $default != null:
return $default(_that.project,_that.requestedByUserId);case _:
  return null;

}
}

}

/// @nodoc


class _DeleteProjectParams implements DeleteProjectParams {
  const _DeleteProjectParams({required this.project, required this.requestedByUserId});
  

@override final  ProjectEntity project;
@override final  String requestedByUserId;

/// Create a copy of DeleteProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteProjectParamsCopyWith<_DeleteProjectParams> get copyWith => __$DeleteProjectParamsCopyWithImpl<_DeleteProjectParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteProjectParams&&(identical(other.project, project) || other.project == project)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,requestedByUserId);

@override
String toString() {
  return 'DeleteProjectParams(project: $project, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class _$DeleteProjectParamsCopyWith<$Res> implements $DeleteProjectParamsCopyWith<$Res> {
  factory _$DeleteProjectParamsCopyWith(_DeleteProjectParams value, $Res Function(_DeleteProjectParams) _then) = __$DeleteProjectParamsCopyWithImpl;
@override @useResult
$Res call({
 ProjectEntity project, String requestedByUserId
});


@override $ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class __$DeleteProjectParamsCopyWithImpl<$Res>
    implements _$DeleteProjectParamsCopyWith<$Res> {
  __$DeleteProjectParamsCopyWithImpl(this._self, this._then);

  final _DeleteProjectParams _self;
  final $Res Function(_DeleteProjectParams) _then;

/// Create a copy of DeleteProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? project = null,Object? requestedByUserId = null,}) {
  return _then(_DeleteProjectParams(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of DeleteProjectParams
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
