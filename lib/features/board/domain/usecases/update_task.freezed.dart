// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateTaskParams {

 BoardEntity get board; String get taskId; String get title; String? get description; TaskPriority get priority; DateTime? get dueDate;
/// Create a copy of UpdateTaskParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTaskParamsCopyWith<UpdateTaskParams> get copyWith => _$UpdateTaskParamsCopyWithImpl<UpdateTaskParams>(this as UpdateTaskParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,title,description,priority,dueDate);

@override
String toString() {
  return 'UpdateTaskParams(board: $board, taskId: $taskId, title: $title, description: $description, priority: $priority, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class $UpdateTaskParamsCopyWith<$Res>  {
  factory $UpdateTaskParamsCopyWith(UpdateTaskParams value, $Res Function(UpdateTaskParams) _then) = _$UpdateTaskParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String taskId, String title, String? description, TaskPriority priority, DateTime? dueDate
});


$BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class _$UpdateTaskParamsCopyWithImpl<$Res>
    implements $UpdateTaskParamsCopyWith<$Res> {
  _$UpdateTaskParamsCopyWithImpl(this._self, this._then);

  final UpdateTaskParams _self;
  final $Res Function(UpdateTaskParams) _then;

/// Create a copy of UpdateTaskParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? taskId = null,Object? title = null,Object? description = freezed,Object? priority = null,Object? dueDate = freezed,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of UpdateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdateTaskParams].
extension UpdateTaskParamsPatterns on UpdateTaskParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateTaskParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateTaskParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateTaskParams value)  $default,){
final _that = this;
switch (_that) {
case _UpdateTaskParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateTaskParams value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateTaskParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.title,_that.description,_that.priority,_that.dueDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)  $default,) {final _that = this;
switch (_that) {
case _UpdateTaskParams():
return $default(_that.board,_that.taskId,_that.title,_that.description,_that.priority,_that.dueDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String taskId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)?  $default,) {final _that = this;
switch (_that) {
case _UpdateTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.title,_that.description,_that.priority,_that.dueDate);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateTaskParams implements UpdateTaskParams {
  const _UpdateTaskParams({required this.board, required this.taskId, required this.title, this.description, this.priority = TaskPriority.medium, this.dueDate});
  

@override final  BoardEntity board;
@override final  String taskId;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  TaskPriority priority;
@override final  DateTime? dueDate;

/// Create a copy of UpdateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTaskParamsCopyWith<_UpdateTaskParams> get copyWith => __$UpdateTaskParamsCopyWithImpl<_UpdateTaskParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,title,description,priority,dueDate);

@override
String toString() {
  return 'UpdateTaskParams(board: $board, taskId: $taskId, title: $title, description: $description, priority: $priority, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class _$UpdateTaskParamsCopyWith<$Res> implements $UpdateTaskParamsCopyWith<$Res> {
  factory _$UpdateTaskParamsCopyWith(_UpdateTaskParams value, $Res Function(_UpdateTaskParams) _then) = __$UpdateTaskParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String taskId, String title, String? description, TaskPriority priority, DateTime? dueDate
});


@override $BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class __$UpdateTaskParamsCopyWithImpl<$Res>
    implements _$UpdateTaskParamsCopyWith<$Res> {
  __$UpdateTaskParamsCopyWithImpl(this._self, this._then);

  final _UpdateTaskParams _self;
  final $Res Function(_UpdateTaskParams) _then;

/// Create a copy of UpdateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? taskId = null,Object? title = null,Object? description = freezed,Object? priority = null,Object? dueDate = freezed,}) {
  return _then(_UpdateTaskParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of UpdateTaskParams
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
