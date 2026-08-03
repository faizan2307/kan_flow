// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoveMemberParams {

 ProjectEntity get project; ProjectMemberEntity get member; String get requestedByUserId;
/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveMemberParamsCopyWith<RemoveMemberParams> get copyWith => _$RemoveMemberParamsCopyWithImpl<RemoveMemberParams>(this as RemoveMemberParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveMemberParams&&(identical(other.project, project) || other.project == project)&&(identical(other.member, member) || other.member == member)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,member,requestedByUserId);

@override
String toString() {
  return 'RemoveMemberParams(project: $project, member: $member, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class $RemoveMemberParamsCopyWith<$Res>  {
  factory $RemoveMemberParamsCopyWith(RemoveMemberParams value, $Res Function(RemoveMemberParams) _then) = _$RemoveMemberParamsCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project, ProjectMemberEntity member, String requestedByUserId
});


$ProjectEntityCopyWith<$Res> get project;$ProjectMemberEntityCopyWith<$Res> get member;

}
/// @nodoc
class _$RemoveMemberParamsCopyWithImpl<$Res>
    implements $RemoveMemberParamsCopyWith<$Res> {
  _$RemoveMemberParamsCopyWithImpl(this._self, this._then);

  final RemoveMemberParams _self;
  final $Res Function(RemoveMemberParams) _then;

/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? project = null,Object? member = null,Object? requestedByUserId = null,}) {
  return _then(_self.copyWith(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectMemberEntityCopyWith<$Res> get member {
  
  return $ProjectMemberEntityCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}


/// Adds pattern-matching-related methods to [RemoveMemberParams].
extension RemoveMemberParamsPatterns on RemoveMemberParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemoveMemberParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoveMemberParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemoveMemberParams value)  $default,){
final _that = this;
switch (_that) {
case _RemoveMemberParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemoveMemberParams value)?  $default,){
final _that = this;
switch (_that) {
case _RemoveMemberParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProjectEntity project,  ProjectMemberEntity member,  String requestedByUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoveMemberParams() when $default != null:
return $default(_that.project,_that.member,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProjectEntity project,  ProjectMemberEntity member,  String requestedByUserId)  $default,) {final _that = this;
switch (_that) {
case _RemoveMemberParams():
return $default(_that.project,_that.member,_that.requestedByUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProjectEntity project,  ProjectMemberEntity member,  String requestedByUserId)?  $default,) {final _that = this;
switch (_that) {
case _RemoveMemberParams() when $default != null:
return $default(_that.project,_that.member,_that.requestedByUserId);case _:
  return null;

}
}

}

/// @nodoc


class _RemoveMemberParams implements RemoveMemberParams {
  const _RemoveMemberParams({required this.project, required this.member, required this.requestedByUserId});
  

@override final  ProjectEntity project;
@override final  ProjectMemberEntity member;
@override final  String requestedByUserId;

/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveMemberParamsCopyWith<_RemoveMemberParams> get copyWith => __$RemoveMemberParamsCopyWithImpl<_RemoveMemberParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveMemberParams&&(identical(other.project, project) || other.project == project)&&(identical(other.member, member) || other.member == member)&&(identical(other.requestedByUserId, requestedByUserId) || other.requestedByUserId == requestedByUserId));
}


@override
int get hashCode => Object.hash(runtimeType,project,member,requestedByUserId);

@override
String toString() {
  return 'RemoveMemberParams(project: $project, member: $member, requestedByUserId: $requestedByUserId)';
}


}

/// @nodoc
abstract mixin class _$RemoveMemberParamsCopyWith<$Res> implements $RemoveMemberParamsCopyWith<$Res> {
  factory _$RemoveMemberParamsCopyWith(_RemoveMemberParams value, $Res Function(_RemoveMemberParams) _then) = __$RemoveMemberParamsCopyWithImpl;
@override @useResult
$Res call({
 ProjectEntity project, ProjectMemberEntity member, String requestedByUserId
});


@override $ProjectEntityCopyWith<$Res> get project;@override $ProjectMemberEntityCopyWith<$Res> get member;

}
/// @nodoc
class __$RemoveMemberParamsCopyWithImpl<$Res>
    implements _$RemoveMemberParamsCopyWith<$Res> {
  __$RemoveMemberParamsCopyWithImpl(this._self, this._then);

  final _RemoveMemberParams _self;
  final $Res Function(_RemoveMemberParams) _then;

/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? project = null,Object? member = null,Object? requestedByUserId = null,}) {
  return _then(_RemoveMemberParams(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity,requestedByUserId: null == requestedByUserId ? _self.requestedByUserId : requestedByUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}/// Create a copy of RemoveMemberParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectMemberEntityCopyWith<$Res> get member {
  
  return $ProjectMemberEntityCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}

// dart format on
