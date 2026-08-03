// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'move_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MoveTaskParams {

/// The CURRENT board snapshot (the bloc has it from the stream).
 BoardEntity get board; String get taskId; String get toColumnId;/// Visual drop position within the target column (0 = top).
 int get dropPosition;
/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveTaskParamsCopyWith<MoveTaskParams> get copyWith => _$MoveTaskParamsCopyWithImpl<MoveTaskParams>(this as MoveTaskParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.toColumnId, toColumnId) || other.toColumnId == toColumnId)&&(identical(other.dropPosition, dropPosition) || other.dropPosition == dropPosition));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,toColumnId,dropPosition);

@override
String toString() {
  return 'MoveTaskParams(board: $board, taskId: $taskId, toColumnId: $toColumnId, dropPosition: $dropPosition)';
}


}

/// @nodoc
abstract mixin class $MoveTaskParamsCopyWith<$Res>  {
  factory $MoveTaskParamsCopyWith(MoveTaskParams value, $Res Function(MoveTaskParams) _then) = _$MoveTaskParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String taskId, String toColumnId, int dropPosition
});


$BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class _$MoveTaskParamsCopyWithImpl<$Res>
    implements $MoveTaskParamsCopyWith<$Res> {
  _$MoveTaskParamsCopyWithImpl(this._self, this._then);

  final MoveTaskParams _self;
  final $Res Function(MoveTaskParams) _then;

/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? taskId = null,Object? toColumnId = null,Object? dropPosition = null,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,toColumnId: null == toColumnId ? _self.toColumnId : toColumnId // ignore: cast_nullable_to_non_nullable
as String,dropPosition: null == dropPosition ? _self.dropPosition : dropPosition // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}


/// Adds pattern-matching-related methods to [MoveTaskParams].
extension MoveTaskParamsPatterns on MoveTaskParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoveTaskParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoveTaskParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoveTaskParams value)  $default,){
final _that = this;
switch (_that) {
case _MoveTaskParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoveTaskParams value)?  $default,){
final _that = this;
switch (_that) {
case _MoveTaskParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  String toColumnId,  int dropPosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoveTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.toColumnId,_that.dropPosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  String toColumnId,  int dropPosition)  $default,) {final _that = this;
switch (_that) {
case _MoveTaskParams():
return $default(_that.board,_that.taskId,_that.toColumnId,_that.dropPosition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String taskId,  String toColumnId,  int dropPosition)?  $default,) {final _that = this;
switch (_that) {
case _MoveTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.toColumnId,_that.dropPosition);case _:
  return null;

}
}

}

/// @nodoc


class _MoveTaskParams implements MoveTaskParams {
  const _MoveTaskParams({required this.board, required this.taskId, required this.toColumnId, required this.dropPosition});
  

/// The CURRENT board snapshot (the bloc has it from the stream).
@override final  BoardEntity board;
@override final  String taskId;
@override final  String toColumnId;
/// Visual drop position within the target column (0 = top).
@override final  int dropPosition;

/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoveTaskParamsCopyWith<_MoveTaskParams> get copyWith => __$MoveTaskParamsCopyWithImpl<_MoveTaskParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoveTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.toColumnId, toColumnId) || other.toColumnId == toColumnId)&&(identical(other.dropPosition, dropPosition) || other.dropPosition == dropPosition));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,toColumnId,dropPosition);

@override
String toString() {
  return 'MoveTaskParams(board: $board, taskId: $taskId, toColumnId: $toColumnId, dropPosition: $dropPosition)';
}


}

/// @nodoc
abstract mixin class _$MoveTaskParamsCopyWith<$Res> implements $MoveTaskParamsCopyWith<$Res> {
  factory _$MoveTaskParamsCopyWith(_MoveTaskParams value, $Res Function(_MoveTaskParams) _then) = __$MoveTaskParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String taskId, String toColumnId, int dropPosition
});


@override $BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class __$MoveTaskParamsCopyWithImpl<$Res>
    implements _$MoveTaskParamsCopyWith<$Res> {
  __$MoveTaskParamsCopyWithImpl(this._self, this._then);

  final _MoveTaskParams _self;
  final $Res Function(_MoveTaskParams) _then;

/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? taskId = null,Object? toColumnId = null,Object? dropPosition = null,}) {
  return _then(_MoveTaskParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,toColumnId: null == toColumnId ? _self.toColumnId : toColumnId // ignore: cast_nullable_to_non_nullable
as String,dropPosition: null == dropPosition ? _self.dropPosition : dropPosition // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of MoveTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}

// dart format on
