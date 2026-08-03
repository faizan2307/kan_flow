// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assign_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AssignTaskParams {

 BoardEntity get board; String get taskId;/// The full member list of the project (caller already holds it).
 List<ProjectMemberEntity> get projectMembers;/// null = unassign the task.
 ProjectMemberEntity? get member;
/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignTaskParamsCopyWith<AssignTaskParams> get copyWith => _$AssignTaskParamsCopyWithImpl<AssignTaskParams>(this as AssignTaskParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&const DeepCollectionEquality().equals(other.projectMembers, projectMembers)&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,const DeepCollectionEquality().hash(projectMembers),member);

@override
String toString() {
  return 'AssignTaskParams(board: $board, taskId: $taskId, projectMembers: $projectMembers, member: $member)';
}


}

/// @nodoc
abstract mixin class $AssignTaskParamsCopyWith<$Res>  {
  factory $AssignTaskParamsCopyWith(AssignTaskParams value, $Res Function(AssignTaskParams) _then) = _$AssignTaskParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String taskId, List<ProjectMemberEntity> projectMembers, ProjectMemberEntity? member
});


$BoardEntityCopyWith<$Res> get board;$ProjectMemberEntityCopyWith<$Res>? get member;

}
/// @nodoc
class _$AssignTaskParamsCopyWithImpl<$Res>
    implements $AssignTaskParamsCopyWith<$Res> {
  _$AssignTaskParamsCopyWithImpl(this._self, this._then);

  final AssignTaskParams _self;
  final $Res Function(AssignTaskParams) _then;

/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? taskId = null,Object? projectMembers = null,Object? member = freezed,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,projectMembers: null == projectMembers ? _self.projectMembers : projectMembers // ignore: cast_nullable_to_non_nullable
as List<ProjectMemberEntity>,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity?,
  ));
}
/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}/// Create a copy of AssignTaskParams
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


/// Adds pattern-matching-related methods to [AssignTaskParams].
extension AssignTaskParamsPatterns on AssignTaskParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignTaskParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignTaskParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignTaskParams value)  $default,){
final _that = this;
switch (_that) {
case _AssignTaskParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignTaskParams value)?  $default,){
final _that = this;
switch (_that) {
case _AssignTaskParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  List<ProjectMemberEntity> projectMembers,  ProjectMemberEntity? member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.projectMembers,_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String taskId,  List<ProjectMemberEntity> projectMembers,  ProjectMemberEntity? member)  $default,) {final _that = this;
switch (_that) {
case _AssignTaskParams():
return $default(_that.board,_that.taskId,_that.projectMembers,_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String taskId,  List<ProjectMemberEntity> projectMembers,  ProjectMemberEntity? member)?  $default,) {final _that = this;
switch (_that) {
case _AssignTaskParams() when $default != null:
return $default(_that.board,_that.taskId,_that.projectMembers,_that.member);case _:
  return null;

}
}

}

/// @nodoc


class _AssignTaskParams implements AssignTaskParams {
  const _AssignTaskParams({required this.board, required this.taskId, required final  List<ProjectMemberEntity> projectMembers, this.member}): _projectMembers = projectMembers;
  

@override final  BoardEntity board;
@override final  String taskId;
/// The full member list of the project (caller already holds it).
 final  List<ProjectMemberEntity> _projectMembers;
/// The full member list of the project (caller already holds it).
@override List<ProjectMemberEntity> get projectMembers {
  if (_projectMembers is EqualUnmodifiableListView) return _projectMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projectMembers);
}

/// null = unassign the task.
@override final  ProjectMemberEntity? member;

/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignTaskParamsCopyWith<_AssignTaskParams> get copyWith => __$AssignTaskParamsCopyWithImpl<_AssignTaskParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignTaskParams&&(identical(other.board, board) || other.board == board)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&const DeepCollectionEquality().equals(other._projectMembers, _projectMembers)&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,board,taskId,const DeepCollectionEquality().hash(_projectMembers),member);

@override
String toString() {
  return 'AssignTaskParams(board: $board, taskId: $taskId, projectMembers: $projectMembers, member: $member)';
}


}

/// @nodoc
abstract mixin class _$AssignTaskParamsCopyWith<$Res> implements $AssignTaskParamsCopyWith<$Res> {
  factory _$AssignTaskParamsCopyWith(_AssignTaskParams value, $Res Function(_AssignTaskParams) _then) = __$AssignTaskParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String taskId, List<ProjectMemberEntity> projectMembers, ProjectMemberEntity? member
});


@override $BoardEntityCopyWith<$Res> get board;@override $ProjectMemberEntityCopyWith<$Res>? get member;

}
/// @nodoc
class __$AssignTaskParamsCopyWithImpl<$Res>
    implements _$AssignTaskParamsCopyWith<$Res> {
  __$AssignTaskParamsCopyWithImpl(this._self, this._then);

  final _AssignTaskParams _self;
  final $Res Function(_AssignTaskParams) _then;

/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? taskId = null,Object? projectMembers = null,Object? member = freezed,}) {
  return _then(_AssignTaskParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,projectMembers: null == projectMembers ? _self._projectMembers : projectMembers // ignore: cast_nullable_to_non_nullable
as List<ProjectMemberEntity>,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as ProjectMemberEntity?,
  ));
}

/// Create a copy of AssignTaskParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}/// Create a copy of AssignTaskParams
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

// dart format on
