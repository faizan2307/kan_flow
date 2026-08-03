// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateTaskParams {

 BoardEntity get board; String get columnId; String get title; String? get description; TaskPriority get priority; String get createdById; String? get assignedToId; String? get assignedToName; DateTime? get dueDate;
/// Create a copy of CreateTaskParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateTaskParamsCopyWith<CreateTaskParams> get copyWith => _$CreateTaskParamsCopyWithImpl<CreateTaskParams>(this as CreateTaskParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.columnId, columnId) || other.columnId == columnId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.createdById, createdById) || other.createdById == createdById)&&(identical(other.assignedToId, assignedToId) || other.assignedToId == assignedToId)&&(identical(other.assignedToName, assignedToName) || other.assignedToName == assignedToName)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,board,columnId,title,description,priority,createdById,assignedToId,assignedToName,dueDate);

@override
String toString() {
  return 'CreateTaskParams(board: $board, columnId: $columnId, title: $title, description: $description, priority: $priority, createdById: $createdById, assignedToId: $assignedToId, assignedToName: $assignedToName, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class $CreateTaskParamsCopyWith<$Res>  {
  factory $CreateTaskParamsCopyWith(CreateTaskParams value, $Res Function(CreateTaskParams) _then) = _$CreateTaskParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String columnId, String title, String? description, TaskPriority priority, String createdById, String? assignedToId, String? assignedToName, DateTime? dueDate
});


$BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class _$CreateTaskParamsCopyWithImpl<$Res>
    implements $CreateTaskParamsCopyWith<$Res> {
  _$CreateTaskParamsCopyWithImpl(this._self, this._then);

  final CreateTaskParams _self;
  final $Res Function(CreateTaskParams) _then;

/// Create a copy of CreateTaskParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? columnId = null,Object? title = null,Object? description = freezed,Object? priority = null,Object? createdById = null,Object? assignedToId = freezed,Object? assignedToName = freezed,Object? dueDate = freezed,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,columnId: null == columnId ? _self.columnId : columnId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,createdById: null == createdById ? _self.createdById : createdById // ignore: cast_nullable_to_non_nullable
as String,assignedToId: freezed == assignedToId ? _self.assignedToId : assignedToId // ignore: cast_nullable_to_non_nullable
as String?,assignedToName: freezed == assignedToName ? _self.assignedToName : assignedToName // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of CreateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateTaskParams].
extension CreateTaskParamsPatterns on CreateTaskParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateTaskParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateTaskParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateTaskParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateTaskParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateTaskParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateTaskParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String columnId,  String title,  String? description,  TaskPriority priority,  String createdById,  String? assignedToId,  String? assignedToName,  DateTime? dueDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateTaskParams() when $default != null:
return $default(_that.board,_that.columnId,_that.title,_that.description,_that.priority,_that.createdById,_that.assignedToId,_that.assignedToName,_that.dueDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String columnId,  String title,  String? description,  TaskPriority priority,  String createdById,  String? assignedToId,  String? assignedToName,  DateTime? dueDate)  $default,) {final _that = this;
switch (_that) {
case _CreateTaskParams():
return $default(_that.board,_that.columnId,_that.title,_that.description,_that.priority,_that.createdById,_that.assignedToId,_that.assignedToName,_that.dueDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String columnId,  String title,  String? description,  TaskPriority priority,  String createdById,  String? assignedToId,  String? assignedToName,  DateTime? dueDate)?  $default,) {final _that = this;
switch (_that) {
case _CreateTaskParams() when $default != null:
return $default(_that.board,_that.columnId,_that.title,_that.description,_that.priority,_that.createdById,_that.assignedToId,_that.assignedToName,_that.dueDate);case _:
  return null;

}
}

}

/// @nodoc


class _CreateTaskParams implements CreateTaskParams {
  const _CreateTaskParams({required this.board, required this.columnId, required this.title, this.description, this.priority = TaskPriority.medium, required this.createdById, this.assignedToId, this.assignedToName, this.dueDate});
  

@override final  BoardEntity board;
@override final  String columnId;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  TaskPriority priority;
@override final  String createdById;
@override final  String? assignedToId;
@override final  String? assignedToName;
@override final  DateTime? dueDate;

/// Create a copy of CreateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTaskParamsCopyWith<_CreateTaskParams> get copyWith => __$CreateTaskParamsCopyWithImpl<_CreateTaskParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.columnId, columnId) || other.columnId == columnId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.createdById, createdById) || other.createdById == createdById)&&(identical(other.assignedToId, assignedToId) || other.assignedToId == assignedToId)&&(identical(other.assignedToName, assignedToName) || other.assignedToName == assignedToName)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,board,columnId,title,description,priority,createdById,assignedToId,assignedToName,dueDate);

@override
String toString() {
  return 'CreateTaskParams(board: $board, columnId: $columnId, title: $title, description: $description, priority: $priority, createdById: $createdById, assignedToId: $assignedToId, assignedToName: $assignedToName, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class _$CreateTaskParamsCopyWith<$Res> implements $CreateTaskParamsCopyWith<$Res> {
  factory _$CreateTaskParamsCopyWith(_CreateTaskParams value, $Res Function(_CreateTaskParams) _then) = __$CreateTaskParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String columnId, String title, String? description, TaskPriority priority, String createdById, String? assignedToId, String? assignedToName, DateTime? dueDate
});


@override $BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class __$CreateTaskParamsCopyWithImpl<$Res>
    implements _$CreateTaskParamsCopyWith<$Res> {
  __$CreateTaskParamsCopyWithImpl(this._self, this._then);

  final _CreateTaskParams _self;
  final $Res Function(_CreateTaskParams) _then;

/// Create a copy of CreateTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? columnId = null,Object? title = null,Object? description = freezed,Object? priority = null,Object? createdById = null,Object? assignedToId = freezed,Object? assignedToName = freezed,Object? dueDate = freezed,}) {
  return _then(_CreateTaskParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,columnId: null == columnId ? _self.columnId : columnId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,createdById: null == createdById ? _self.createdById : createdById // ignore: cast_nullable_to_non_nullable
as String,assignedToId: freezed == assignedToId ? _self.assignedToId : assignedToId // ignore: cast_nullable_to_non_nullable
as String?,assignedToName: freezed == assignedToName ? _self.assignedToName : assignedToName // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of CreateTaskParams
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
