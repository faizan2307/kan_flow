// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watch_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchBoardParams {

 String get projectId;
/// Create a copy of WatchBoardParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchBoardParamsCopyWith<WatchBoardParams> get copyWith => _$WatchBoardParamsCopyWithImpl<WatchBoardParams>(this as WatchBoardParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchBoardParams&&(identical(other.projectId, projectId) || other.projectId == projectId));
}


@override
int get hashCode => Object.hash(runtimeType,projectId);

@override
String toString() {
  return 'WatchBoardParams(projectId: $projectId)';
}


}

/// @nodoc
abstract mixin class $WatchBoardParamsCopyWith<$Res>  {
  factory $WatchBoardParamsCopyWith(WatchBoardParams value, $Res Function(WatchBoardParams) _then) = _$WatchBoardParamsCopyWithImpl;
@useResult
$Res call({
 String projectId
});




}
/// @nodoc
class _$WatchBoardParamsCopyWithImpl<$Res>
    implements $WatchBoardParamsCopyWith<$Res> {
  _$WatchBoardParamsCopyWithImpl(this._self, this._then);

  final WatchBoardParams _self;
  final $Res Function(WatchBoardParams) _then;

/// Create a copy of WatchBoardParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectId = null,}) {
  return _then(_self.copyWith(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchBoardParams].
extension WatchBoardParamsPatterns on WatchBoardParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchBoardParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchBoardParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchBoardParams value)  $default,){
final _that = this;
switch (_that) {
case _WatchBoardParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchBoardParams value)?  $default,){
final _that = this;
switch (_that) {
case _WatchBoardParams() when $default != null:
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
case _WatchBoardParams() when $default != null:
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
case _WatchBoardParams():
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
case _WatchBoardParams() when $default != null:
return $default(_that.projectId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchBoardParams implements WatchBoardParams {
  const _WatchBoardParams({required this.projectId});
  

@override final  String projectId;

/// Create a copy of WatchBoardParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchBoardParamsCopyWith<_WatchBoardParams> get copyWith => __$WatchBoardParamsCopyWithImpl<_WatchBoardParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchBoardParams&&(identical(other.projectId, projectId) || other.projectId == projectId));
}


@override
int get hashCode => Object.hash(runtimeType,projectId);

@override
String toString() {
  return 'WatchBoardParams(projectId: $projectId)';
}


}

/// @nodoc
abstract mixin class _$WatchBoardParamsCopyWith<$Res> implements $WatchBoardParamsCopyWith<$Res> {
  factory _$WatchBoardParamsCopyWith(_WatchBoardParams value, $Res Function(_WatchBoardParams) _then) = __$WatchBoardParamsCopyWithImpl;
@override @useResult
$Res call({
 String projectId
});




}
/// @nodoc
class __$WatchBoardParamsCopyWithImpl<$Res>
    implements _$WatchBoardParamsCopyWith<$Res> {
  __$WatchBoardParamsCopyWithImpl(this._self, this._then);

  final _WatchBoardParams _self;
  final $Res Function(_WatchBoardParams) _then;

/// Create a copy of WatchBoardParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectId = null,}) {
  return _then(_WatchBoardParams(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
