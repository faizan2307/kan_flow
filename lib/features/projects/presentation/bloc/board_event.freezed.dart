// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'board_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BoardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BoardEvent()';
}


}

/// @nodoc
class $BoardEventCopyWith<$Res>  {
$BoardEventCopyWith(BoardEvent _, $Res Function(BoardEvent) __);
}


/// Adds pattern-matching-related methods to [BoardEvent].
extension BoardEventPatterns on BoardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BoardStarted value)?  started,TResult Function( BoardUpdated value)?  boardUpdated,TResult Function( BoardProjectUpdated value)?  projectUpdated,TResult Function( BoardTaskDropped value)?  taskDropped,TResult Function( BoardCreateTaskRequested value)?  createTaskRequested,TResult Function( BoardDeleteTaskRequested value)?  deleteTaskRequested,TResult Function( BoardAssignTaskRequested value)?  assignTaskRequested,TResult Function( BoardAddMemberRequested value)?  addMemberRequested,TResult Function( BoardRemoveMemberRequested value)?  removeMemberRequested,TResult Function( BoardActionErrorCleared value)?  actionErrorCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BoardStarted() when started != null:
return started(_that);case BoardUpdated() when boardUpdated != null:
return boardUpdated(_that);case BoardProjectUpdated() when projectUpdated != null:
return projectUpdated(_that);case BoardTaskDropped() when taskDropped != null:
return taskDropped(_that);case BoardCreateTaskRequested() when createTaskRequested != null:
return createTaskRequested(_that);case BoardDeleteTaskRequested() when deleteTaskRequested != null:
return deleteTaskRequested(_that);case BoardAssignTaskRequested() when assignTaskRequested != null:
return assignTaskRequested(_that);case BoardAddMemberRequested() when addMemberRequested != null:
return addMemberRequested(_that);case BoardRemoveMemberRequested() when removeMemberRequested != null:
return removeMemberRequested(_that);case BoardActionErrorCleared() when actionErrorCleared != null:
return actionErrorCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BoardStarted value)  started,required TResult Function( BoardUpdated value)  boardUpdated,required TResult Function( BoardProjectUpdated value)  projectUpdated,required TResult Function( BoardTaskDropped value)  taskDropped,required TResult Function( BoardCreateTaskRequested value)  createTaskRequested,required TResult Function( BoardDeleteTaskRequested value)  deleteTaskRequested,required TResult Function( BoardAssignTaskRequested value)  assignTaskRequested,required TResult Function( BoardAddMemberRequested value)  addMemberRequested,required TResult Function( BoardRemoveMemberRequested value)  removeMemberRequested,required TResult Function( BoardActionErrorCleared value)  actionErrorCleared,}){
final _that = this;
switch (_that) {
case BoardStarted():
return started(_that);case BoardUpdated():
return boardUpdated(_that);case BoardProjectUpdated():
return projectUpdated(_that);case BoardTaskDropped():
return taskDropped(_that);case BoardCreateTaskRequested():
return createTaskRequested(_that);case BoardDeleteTaskRequested():
return deleteTaskRequested(_that);case BoardAssignTaskRequested():
return assignTaskRequested(_that);case BoardAddMemberRequested():
return addMemberRequested(_that);case BoardRemoveMemberRequested():
return removeMemberRequested(_that);case BoardActionErrorCleared():
return actionErrorCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BoardStarted value)?  started,TResult? Function( BoardUpdated value)?  boardUpdated,TResult? Function( BoardProjectUpdated value)?  projectUpdated,TResult? Function( BoardTaskDropped value)?  taskDropped,TResult? Function( BoardCreateTaskRequested value)?  createTaskRequested,TResult? Function( BoardDeleteTaskRequested value)?  deleteTaskRequested,TResult? Function( BoardAssignTaskRequested value)?  assignTaskRequested,TResult? Function( BoardAddMemberRequested value)?  addMemberRequested,TResult? Function( BoardRemoveMemberRequested value)?  removeMemberRequested,TResult? Function( BoardActionErrorCleared value)?  actionErrorCleared,}){
final _that = this;
switch (_that) {
case BoardStarted() when started != null:
return started(_that);case BoardUpdated() when boardUpdated != null:
return boardUpdated(_that);case BoardProjectUpdated() when projectUpdated != null:
return projectUpdated(_that);case BoardTaskDropped() when taskDropped != null:
return taskDropped(_that);case BoardCreateTaskRequested() when createTaskRequested != null:
return createTaskRequested(_that);case BoardDeleteTaskRequested() when deleteTaskRequested != null:
return deleteTaskRequested(_that);case BoardAssignTaskRequested() when assignTaskRequested != null:
return assignTaskRequested(_that);case BoardAddMemberRequested() when addMemberRequested != null:
return addMemberRequested(_that);case BoardRemoveMemberRequested() when removeMemberRequested != null:
return removeMemberRequested(_that);case BoardActionErrorCleared() when actionErrorCleared != null:
return actionErrorCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Either<Failure, BoardEntity> result)?  boardUpdated,TResult Function( Either<Failure, ProjectEntity> result)?  projectUpdated,TResult Function( String taskId,  String toColumnId,  int dropPosition)?  taskDropped,TResult Function( String columnId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)?  createTaskRequested,TResult Function( String taskId)?  deleteTaskRequested,TResult Function( String taskId,  ProjectMemberEntity? member)?  assignTaskRequested,TResult Function( String email,  ProjectRole role)?  addMemberRequested,TResult Function( ProjectMemberEntity member)?  removeMemberRequested,TResult Function()?  actionErrorCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BoardStarted() when started != null:
return started();case BoardUpdated() when boardUpdated != null:
return boardUpdated(_that.result);case BoardProjectUpdated() when projectUpdated != null:
return projectUpdated(_that.result);case BoardTaskDropped() when taskDropped != null:
return taskDropped(_that.taskId,_that.toColumnId,_that.dropPosition);case BoardCreateTaskRequested() when createTaskRequested != null:
return createTaskRequested(_that.columnId,_that.title,_that.description,_that.priority,_that.dueDate);case BoardDeleteTaskRequested() when deleteTaskRequested != null:
return deleteTaskRequested(_that.taskId);case BoardAssignTaskRequested() when assignTaskRequested != null:
return assignTaskRequested(_that.taskId,_that.member);case BoardAddMemberRequested() when addMemberRequested != null:
return addMemberRequested(_that.email,_that.role);case BoardRemoveMemberRequested() when removeMemberRequested != null:
return removeMemberRequested(_that.member);case BoardActionErrorCleared() when actionErrorCleared != null:
return actionErrorCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Either<Failure, BoardEntity> result)  boardUpdated,required TResult Function( Either<Failure, ProjectEntity> result)  projectUpdated,required TResult Function( String taskId,  String toColumnId,  int dropPosition)  taskDropped,required TResult Function( String columnId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)  createTaskRequested,required TResult Function( String taskId)  deleteTaskRequested,required TResult Function( String taskId,  ProjectMemberEntity? member)  assignTaskRequested,required TResult Function( String email,  ProjectRole role)  addMemberRequested,required TResult Function( ProjectMemberEntity member)  removeMemberRequested,required TResult Function()  actionErrorCleared,}) {final _that = this;
switch (_that) {
case BoardStarted():
return started();case BoardUpdated():
return boardUpdated(_that.result);case BoardProjectUpdated():
return projectUpdated(_that.result);case BoardTaskDropped():
return taskDropped(_that.taskId,_that.toColumnId,_that.dropPosition);case BoardCreateTaskRequested():
return createTaskRequested(_that.columnId,_that.title,_that.description,_that.priority,_that.dueDate);case BoardDeleteTaskRequested():
return deleteTaskRequested(_that.taskId);case BoardAssignTaskRequested():
return assignTaskRequested(_that.taskId,_that.member);case BoardAddMemberRequested():
return addMemberRequested(_that.email,_that.role);case BoardRemoveMemberRequested():
return removeMemberRequested(_that.member);case BoardActionErrorCleared():
return actionErrorCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Either<Failure, BoardEntity> result)?  boardUpdated,TResult? Function( Either<Failure, ProjectEntity> result)?  projectUpdated,TResult? Function( String taskId,  String toColumnId,  int dropPosition)?  taskDropped,TResult? Function( String columnId,  String title,  String? description,  TaskPriority priority,  DateTime? dueDate)?  createTaskRequested,TResult? Function( String taskId)?  deleteTaskRequested,TResult? Function( String taskId,  ProjectMemberEntity? member)?  assignTaskRequested,TResult? Function( String email,  ProjectRole role)?  addMemberRequested,TResult? Function( ProjectMemberEntity member)?  removeMemberRequested,TResult? Function()?  actionErrorCleared,}) {final _that = this;
switch (_that) {
case BoardStarted() when started != null:
return started();case BoardUpdated() when boardUpdated != null:
return boardUpdated(_that.result);case BoardProjectUpdated() when projectUpdated != null:
return projectUpdated(_that.result);case BoardTaskDropped() when taskDropped != null:
return taskDropped(_that.taskId,_that.toColumnId,_that.dropPosition);case BoardCreateTaskRequested() when createTaskRequested != null:
return createTaskRequested(_that.columnId,_that.title,_that.description,_that.priority,_that.dueDate);case BoardDeleteTaskRequested() when deleteTaskRequested != null:
return deleteTaskRequested(_that.taskId);case BoardAssignTaskRequested() when assignTaskRequested != null:
return assignTaskRequested(_that.taskId,_that.member);case BoardAddMemberRequested() when addMemberRequested != null:
return addMemberRequested(_that.email,_that.role);case BoardRemoveMemberRequested() when removeMemberRequested != null:
return removeMemberRequested(_that.member);case BoardActionErrorCleared() when actionErrorCleared != null:
return actionErrorCleared();case _:
  return null;

}
}

}

/// @nodoc


class BoardStarted implements BoardEvent {
  const BoardStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BoardEvent.started()';
}


}




/// @nodoc


class BoardUpdated implements BoardEvent {
  const BoardUpdated(this.result);
  

 final  Either<Failure, BoardEntity> result;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardUpdatedCopyWith<BoardUpdated> get copyWith => _$BoardUpdatedCopyWithImpl<BoardUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardUpdated&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'BoardEvent.boardUpdated(result: $result)';
}


}

/// @nodoc
abstract mixin class $BoardUpdatedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardUpdatedCopyWith(BoardUpdated value, $Res Function(BoardUpdated) _then) = _$BoardUpdatedCopyWithImpl;
@useResult
$Res call({
 Either<Failure, BoardEntity> result
});




}
/// @nodoc
class _$BoardUpdatedCopyWithImpl<$Res>
    implements $BoardUpdatedCopyWith<$Res> {
  _$BoardUpdatedCopyWithImpl(this._self, this._then);

  final BoardUpdated _self;
  final $Res Function(BoardUpdated) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(BoardUpdated(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, BoardEntity>,
  ));
}


}

/// @nodoc


class BoardProjectUpdated implements BoardEvent {
  const BoardProjectUpdated(this.result);
  

 final  Either<Failure, ProjectEntity> result;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardProjectUpdatedCopyWith<BoardProjectUpdated> get copyWith => _$BoardProjectUpdatedCopyWithImpl<BoardProjectUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardProjectUpdated&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'BoardEvent.projectUpdated(result: $result)';
}


}

/// @nodoc
abstract mixin class $BoardProjectUpdatedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardProjectUpdatedCopyWith(BoardProjectUpdated value, $Res Function(BoardProjectUpdated) _then) = _$BoardProjectUpdatedCopyWithImpl;
@useResult
$Res call({
 Either<Failure, ProjectEntity> result
});




}
/// @nodoc
class _$BoardProjectUpdatedCopyWithImpl<$Res>
    implements $BoardProjectUpdatedCopyWith<$Res> {
  _$BoardProjectUpdatedCopyWithImpl(this._self, this._then);

  final BoardProjectUpdated _self;
  final $Res Function(BoardProjectUpdated) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(BoardProjectUpdated(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, ProjectEntity>,
  ));
}


}

/// @nodoc


class BoardTaskDropped implements BoardEvent {
  const BoardTaskDropped({required this.taskId, required this.toColumnId, required this.dropPosition});
  

 final  String taskId;
 final  String toColumnId;
 final  int dropPosition;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardTaskDroppedCopyWith<BoardTaskDropped> get copyWith => _$BoardTaskDroppedCopyWithImpl<BoardTaskDropped>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardTaskDropped&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.toColumnId, toColumnId) || other.toColumnId == toColumnId)&&(identical(other.dropPosition, dropPosition) || other.dropPosition == dropPosition));
}


@override
int get hashCode => Object.hash(runtimeType,taskId,toColumnId,dropPosition);

@override
String toString() {
  return 'BoardEvent.taskDropped(taskId: $taskId, toColumnId: $toColumnId, dropPosition: $dropPosition)';
}


}

/// @nodoc
abstract mixin class $BoardTaskDroppedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardTaskDroppedCopyWith(BoardTaskDropped value, $Res Function(BoardTaskDropped) _then) = _$BoardTaskDroppedCopyWithImpl;
@useResult
$Res call({
 String taskId, String toColumnId, int dropPosition
});




}
/// @nodoc
class _$BoardTaskDroppedCopyWithImpl<$Res>
    implements $BoardTaskDroppedCopyWith<$Res> {
  _$BoardTaskDroppedCopyWithImpl(this._self, this._then);

  final BoardTaskDropped _self;
  final $Res Function(BoardTaskDropped) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? toColumnId = null,Object? dropPosition = null,}) {
  return _then(BoardTaskDropped(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,toColumnId: null == toColumnId ? _self.toColumnId : toColumnId // ignore: cast_nullable_to_non_nullable
as String,dropPosition: null == dropPosition ? _self.dropPosition : dropPosition // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BoardCreateTaskRequested implements BoardEvent {
  const BoardCreateTaskRequested({required this.columnId, required this.title, this.description, this.priority = TaskPriority.medium, this.dueDate});
  

 final  String columnId;
 final  String title;
 final  String? description;
@JsonKey() final  TaskPriority priority;
 final  DateTime? dueDate;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardCreateTaskRequestedCopyWith<BoardCreateTaskRequested> get copyWith => _$BoardCreateTaskRequestedCopyWithImpl<BoardCreateTaskRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardCreateTaskRequested&&(identical(other.columnId, columnId) || other.columnId == columnId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,columnId,title,description,priority,dueDate);

@override
String toString() {
  return 'BoardEvent.createTaskRequested(columnId: $columnId, title: $title, description: $description, priority: $priority, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class $BoardCreateTaskRequestedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardCreateTaskRequestedCopyWith(BoardCreateTaskRequested value, $Res Function(BoardCreateTaskRequested) _then) = _$BoardCreateTaskRequestedCopyWithImpl;
@useResult
$Res call({
 String columnId, String title, String? description, TaskPriority priority, DateTime? dueDate
});




}
/// @nodoc
class _$BoardCreateTaskRequestedCopyWithImpl<$Res>
    implements $BoardCreateTaskRequestedCopyWith<$Res> {
  _$BoardCreateTaskRequestedCopyWithImpl(this._self, this._then);

  final BoardCreateTaskRequested _self;
  final $Res Function(BoardCreateTaskRequested) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? columnId = null,Object? title = null,Object? description = freezed,Object? priority = null,Object? dueDate = freezed,}) {
  return _then(BoardCreateTaskRequested(
columnId: null == columnId ? _self.columnId : columnId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class BoardDeleteTaskRequested implements BoardEvent {
  const BoardDeleteTaskRequested({required this.taskId});
  

 final  String taskId;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardDeleteTaskRequestedCopyWith<BoardDeleteTaskRequested> get copyWith => _$BoardDeleteTaskRequestedCopyWithImpl<BoardDeleteTaskRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardDeleteTaskRequested&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'BoardEvent.deleteTaskRequested(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class $BoardDeleteTaskRequestedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardDeleteTaskRequestedCopyWith(BoardDeleteTaskRequested value, $Res Function(BoardDeleteTaskRequested) _then) = _$BoardDeleteTaskRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId
});




}
/// @nodoc
class _$BoardDeleteTaskRequestedCopyWithImpl<$Res>
    implements $BoardDeleteTaskRequestedCopyWith<$Res> {
  _$BoardDeleteTaskRequestedCopyWithImpl(this._self, this._then);

  final BoardDeleteTaskRequested _self;
  final $Res Function(BoardDeleteTaskRequested) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,}) {
  return _then(BoardDeleteTaskRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BoardAssignTaskRequested implements BoardEvent {
  const BoardAssignTaskRequested({required this.taskId, this.member});
  

 final  String taskId;
 final  ProjectMemberEntity? member;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardAssignTaskRequestedCopyWith<BoardAssignTaskRequested> get copyWith => _$BoardAssignTaskRequestedCopyWithImpl<BoardAssignTaskRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardAssignTaskRequested&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,taskId,member);

@override
String toString() {
  return 'BoardEvent.assignTaskRequested(taskId: $taskId, member: $member)';
}


}

/// @nodoc
abstract mixin class $BoardAssignTaskRequestedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardAssignTaskRequestedCopyWith(BoardAssignTaskRequested value, $Res Function(BoardAssignTaskRequested) _then) = _$BoardAssignTaskRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId, ProjectMemberEntity? member
});


$ProjectMemberEntityCopyWith<$Res>? get member;

}
/// @nodoc
class _$BoardAssignTaskRequestedCopyWithImpl<$Res>
    implements $BoardAssignTaskRequestedCopyWith<$Res> {
  _$BoardAssignTaskRequestedCopyWithImpl(this._self, this._then);

  final BoardAssignTaskRequested _self;
  final $Res Function(BoardAssignTaskRequested) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? member = freezed,}) {
  return _then(BoardAssignTaskRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity?,
  ));
}

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectMemberEntityCopyWith<$Res>? get member {
    if (_self.member == null) {
    return null;
  }

  return $ProjectMemberEntityCopyWith<$Res>(_self.member!, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}

/// @nodoc


class BoardAddMemberRequested implements BoardEvent {
  const BoardAddMemberRequested({required this.email, this.role = ProjectRole.member});
  

 final  String email;
@JsonKey() final  ProjectRole role;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardAddMemberRequestedCopyWith<BoardAddMemberRequested> get copyWith => _$BoardAddMemberRequestedCopyWithImpl<BoardAddMemberRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardAddMemberRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role));
}


@override
int get hashCode => Object.hash(runtimeType,email,role);

@override
String toString() {
  return 'BoardEvent.addMemberRequested(email: $email, role: $role)';
}


}

/// @nodoc
abstract mixin class $BoardAddMemberRequestedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardAddMemberRequestedCopyWith(BoardAddMemberRequested value, $Res Function(BoardAddMemberRequested) _then) = _$BoardAddMemberRequestedCopyWithImpl;
@useResult
$Res call({
 String email, ProjectRole role
});




}
/// @nodoc
class _$BoardAddMemberRequestedCopyWithImpl<$Res>
    implements $BoardAddMemberRequestedCopyWith<$Res> {
  _$BoardAddMemberRequestedCopyWithImpl(this._self, this._then);

  final BoardAddMemberRequested _self;
  final $Res Function(BoardAddMemberRequested) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? role = null,}) {
  return _then(BoardAddMemberRequested(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ProjectRole,
  ));
}


}

/// @nodoc


class BoardRemoveMemberRequested implements BoardEvent {
  const BoardRemoveMemberRequested({required this.member});
  

 final  ProjectMemberEntity member;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardRemoveMemberRequestedCopyWith<BoardRemoveMemberRequested> get copyWith => _$BoardRemoveMemberRequestedCopyWithImpl<BoardRemoveMemberRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardRemoveMemberRequested&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,member);

@override
String toString() {
  return 'BoardEvent.removeMemberRequested(member: $member)';
}


}

/// @nodoc
abstract mixin class $BoardRemoveMemberRequestedCopyWith<$Res> implements $BoardEventCopyWith<$Res> {
  factory $BoardRemoveMemberRequestedCopyWith(BoardRemoveMemberRequested value, $Res Function(BoardRemoveMemberRequested) _then) = _$BoardRemoveMemberRequestedCopyWithImpl;
@useResult
$Res call({
 ProjectMemberEntity member
});


$ProjectMemberEntityCopyWith<$Res> get member;

}
/// @nodoc
class _$BoardRemoveMemberRequestedCopyWithImpl<$Res>
    implements $BoardRemoveMemberRequestedCopyWith<$Res> {
  _$BoardRemoveMemberRequestedCopyWithImpl(this._self, this._then);

  final BoardRemoveMemberRequested _self;
  final $Res Function(BoardRemoveMemberRequested) _then;

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? member = null,}) {
  return _then(BoardRemoveMemberRequested(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity,
  ));
}

/// Create a copy of BoardEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectMemberEntityCopyWith<$Res> get member {
  
  return $ProjectMemberEntityCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}

/// @nodoc


class BoardActionErrorCleared implements BoardEvent {
  const BoardActionErrorCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardActionErrorCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BoardEvent.actionErrorCleared()';
}


}




// dart format on
