// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watch_project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchProjectParams {

 String get projectId;
/// Create a copy of WatchProjectParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchProjectParamsCopyWith<WatchProjectParams> get copyWith => _$WatchProjectParamsCopyWithImpl<WatchProjectParams>(this as WatchProjectParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchProjectParams&&(identical(other.projectId, projectId) || other.projectId == projectId));
}


@override
int get hashCode => Object.hash(runtimeType,projectId);

@override
String toString() {
  return 'WatchProjectParams(projectId: $projectId)';
}


}

/// @nodoc
abstract mixin class $WatchProjectParamsCopyWith<$Res>  {
  factory $WatchProjectParamsCopyWith(WatchProjectParams value, $Res Function(WatchProjectParams) _then) = _$WatchProjectParamsCopyWithImpl;
@useResult
$Res call({
 String projectId
});




}
/// @nodoc
class _$WatchProjectParamsCopyWithImpl<$Res>
    implements $WatchProjectParamsCopyWith<$Res> {
  _$WatchProjectParamsCopyWithImpl(this._self, this._then);

  final WatchProjectParams _self;
  final $Res Function(WatchProjectParams) _then;

/// Create a copy of WatchProjectParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectId = null,}) {
  return _then(_self.copyWith(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchProjectParams].
extension WatchProjectParamsPatterns on WatchProjectParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchProjectParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchProjectParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchProjectParams value)  $default,){
final _that = this;
switch (_that) {
case _WatchProjectParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchProjectParams value)?  $default,){
final _that = this;
switch (_that) {
case _WatchProjectParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String projectId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchProjectParams() when $default != null:
return $default(_that.projectId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String projectId)  $default,) {final _that = this;
switch (_that) {
case _WatchProjectParams():
return $default(_that.projectId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String projectId)?  $default,) {final _that = this;
switch (_that) {
case _WatchProjectParams() when $default != null:
return $default(_that.projectId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchProjectParams implements WatchProjectParams {
  const _WatchProjectParams({required this.projectId});
  

@override final  String projectId;

/// Create a copy of WatchProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchProjectParamsCopyWith<_WatchProjectParams> get copyWith => __$WatchProjectParamsCopyWithImpl<_WatchProjectParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchProjectParams&&(identical(other.projectId, projectId) || other.projectId == projectId));
}


@override
int get hashCode => Object.hash(runtimeType,projectId);

@override
String toString() {
  return 'WatchProjectParams(projectId: $projectId)';
}


}

/// @nodoc
abstract mixin class _$WatchProjectParamsCopyWith<$Res> implements $WatchProjectParamsCopyWith<$Res> {
  factory _$WatchProjectParamsCopyWith(_WatchProjectParams value, $Res Function(_WatchProjectParams) _then) = __$WatchProjectParamsCopyWithImpl;
@override @useResult
$Res call({
 String projectId
});




}
/// @nodoc
class __$WatchProjectParamsCopyWithImpl<$Res>
    implements _$WatchProjectParamsCopyWith<$Res> {
  __$WatchProjectParamsCopyWithImpl(this._self, this._then);

  final _WatchProjectParams _self;
  final $Res Function(_WatchProjectParams) _then;

/// Create a copy of WatchProjectParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectId = null,}) {
  return _then(_WatchProjectParams(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
