// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'board_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ColumnEntity {

 String get id; String get projectId; String get name; double get orderIndex; String get colorHex; int? get taskLimit;// WIP limit; null = unlimited
 List<TaskEntity> get tasks;
/// Create a copy of ColumnEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColumnEntityCopyWith<ColumnEntity> get copyWith => _$ColumnEntityCopyWithImpl<ColumnEntity>(this as ColumnEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColumnEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.name, name) || other.name == name)&&(identical(other.orderIndex, orderIndex) || other.orderIndex == orderIndex)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.taskLimit, taskLimit) || other.taskLimit == taskLimit)&&const DeepCollectionEquality().equals(other.tasks, tasks));
}


@override
int get hashCode => Object.hash(runtimeType,id,projectId,name,orderIndex,colorHex,taskLimit,const DeepCollectionEquality().hash(tasks));

@override
String toString() {
  return 'ColumnEntity(id: $id, projectId: $projectId, name: $name, orderIndex: $orderIndex, colorHex: $colorHex, taskLimit: $taskLimit, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class $ColumnEntityCopyWith<$Res>  {
  factory $ColumnEntityCopyWith(ColumnEntity value, $Res Function(ColumnEntity) _then) = _$ColumnEntityCopyWithImpl;
@useResult
$Res call({
 String id, String projectId, String name, double orderIndex, String colorHex, int? taskLimit, List<TaskEntity> tasks
});




}
/// @nodoc
class _$ColumnEntityCopyWithImpl<$Res>
    implements $ColumnEntityCopyWith<$Res> {
  _$ColumnEntityCopyWithImpl(this._self, this._then);

  final ColumnEntity _self;
  final $Res Function(ColumnEntity) _then;

/// Create a copy of ColumnEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? projectId = null,Object? name = null,Object? orderIndex = null,Object? colorHex = null,Object? taskLimit = freezed,Object? tasks = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,orderIndex: null == orderIndex ? _self.orderIndex : orderIndex // ignore: cast_nullable_to_non_nullable
as double,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,taskLimit: freezed == taskLimit ? _self.taskLimit : taskLimit // ignore: cast_nullable_to_non_nullable
as int?,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [ColumnEntity].
extension ColumnEntityPatterns on ColumnEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColumnEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColumnEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColumnEntity value)  $default,){
final _that = this;
switch (_that) {
case _ColumnEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColumnEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ColumnEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String projectId,  String name,  double orderIndex,  String colorHex,  int? taskLimit,  List<TaskEntity> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColumnEntity() when $default != null:
return $default(_that.id,_that.projectId,_that.name,_that.orderIndex,_that.colorHex,_that.taskLimit,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String projectId,  String name,  double orderIndex,  String colorHex,  int? taskLimit,  List<TaskEntity> tasks)  $default,) {final _that = this;
switch (_that) {
case _ColumnEntity():
return $default(_that.id,_that.projectId,_that.name,_that.orderIndex,_that.colorHex,_that.taskLimit,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String projectId,  String name,  double orderIndex,  String colorHex,  int? taskLimit,  List<TaskEntity> tasks)?  $default,) {final _that = this;
switch (_that) {
case _ColumnEntity() when $default != null:
return $default(_that.id,_that.projectId,_that.name,_that.orderIndex,_that.colorHex,_that.taskLimit,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc


class _ColumnEntity extends ColumnEntity {
  const _ColumnEntity({required this.id, required this.projectId, required this.name, required this.orderIndex, this.colorHex = '#94A3B8', this.taskLimit, final  List<TaskEntity> tasks = const <TaskEntity>[]}): _tasks = tasks,super._();
  

@override final  String id;
@override final  String projectId;
@override final  String name;
@override final  double orderIndex;
@override@JsonKey() final  String colorHex;
@override final  int? taskLimit;
// WIP limit; null = unlimited
 final  List<TaskEntity> _tasks;
// WIP limit; null = unlimited
@override@JsonKey() List<TaskEntity> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of ColumnEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColumnEntityCopyWith<_ColumnEntity> get copyWith => __$ColumnEntityCopyWithImpl<_ColumnEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColumnEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.name, name) || other.name == name)&&(identical(other.orderIndex, orderIndex) || other.orderIndex == orderIndex)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.taskLimit, taskLimit) || other.taskLimit == taskLimit)&&const DeepCollectionEquality().equals(other._tasks, _tasks));
}


@override
int get hashCode => Object.hash(runtimeType,id,projectId,name,orderIndex,colorHex,taskLimit,const DeepCollectionEquality().hash(_tasks));

@override
String toString() {
  return 'ColumnEntity(id: $id, projectId: $projectId, name: $name, orderIndex: $orderIndex, colorHex: $colorHex, taskLimit: $taskLimit, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$ColumnEntityCopyWith<$Res> implements $ColumnEntityCopyWith<$Res> {
  factory _$ColumnEntityCopyWith(_ColumnEntity value, $Res Function(_ColumnEntity) _then) = __$ColumnEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String projectId, String name, double orderIndex, String colorHex, int? taskLimit, List<TaskEntity> tasks
});




}
/// @nodoc
class __$ColumnEntityCopyWithImpl<$Res>
    implements _$ColumnEntityCopyWith<$Res> {
  __$ColumnEntityCopyWithImpl(this._self, this._then);

  final _ColumnEntity _self;
  final $Res Function(_ColumnEntity) _then;

/// Create a copy of ColumnEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? projectId = null,Object? name = null,Object? orderIndex = null,Object? colorHex = null,Object? taskLimit = freezed,Object? tasks = null,}) {
  return _then(_ColumnEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,orderIndex: null == orderIndex ? _self.orderIndex : orderIndex // ignore: cast_nullable_to_non_nullable
as double,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,taskLimit: freezed == taskLimit ? _self.taskLimit : taskLimit // ignore: cast_nullable_to_non_nullable
as int?,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskEntity>,
  ));
}


}

/// @nodoc
mixin _$BoardEntity {

 String get projectId; List<ColumnEntity> get columns;
/// Create a copy of BoardEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<BoardEntity> get copyWith => _$BoardEntityCopyWithImpl<BoardEntity>(this as BoardEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardEntity&&(identical(other.projectId, projectId) || other.projectId == projectId)&&const DeepCollectionEquality().equals(other.columns, columns));
}


@override
int get hashCode => Object.hash(runtimeType,projectId,const DeepCollectionEquality().hash(columns));

@override
String toString() {
  return 'BoardEntity(projectId: $projectId, columns: $columns)';
}


}

/// @nodoc
abstract mixin class $BoardEntityCopyWith<$Res>  {
  factory $BoardEntityCopyWith(BoardEntity value, $Res Function(BoardEntity) _then) = _$BoardEntityCopyWithImpl;
@useResult
$Res call({
 String projectId, List<ColumnEntity> columns
});




}
/// @nodoc
class _$BoardEntityCopyWithImpl<$Res>
    implements $BoardEntityCopyWith<$Res> {
  _$BoardEntityCopyWithImpl(this._self, this._then);

  final BoardEntity _self;
  final $Res Function(BoardEntity) _then;

/// Create a copy of BoardEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectId = null,Object? columns = null,}) {
  return _then(_self.copyWith(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<ColumnEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [BoardEntity].
extension BoardEntityPatterns on BoardEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BoardEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BoardEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BoardEntity value)  $default,){
final _that = this;
switch (_that) {
case _BoardEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BoardEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BoardEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String projectId,  List<ColumnEntity> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BoardEntity() when $default != null:
return $default(_that.projectId,_that.columns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String projectId,  List<ColumnEntity> columns)  $default,) {final _that = this;
switch (_that) {
case _BoardEntity():
return $default(_that.projectId,_that.columns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String projectId,  List<ColumnEntity> columns)?  $default,) {final _that = this;
switch (_that) {
case _BoardEntity() when $default != null:
return $default(_that.projectId,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _BoardEntity extends BoardEntity {
  const _BoardEntity({required this.projectId, final  List<ColumnEntity> columns = const <ColumnEntity>[]}): _columns = columns,super._();
  

@override final  String projectId;
 final  List<ColumnEntity> _columns;
@override@JsonKey() List<ColumnEntity> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of BoardEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoardEntityCopyWith<_BoardEntity> get copyWith => __$BoardEntityCopyWithImpl<_BoardEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BoardEntity&&(identical(other.projectId, projectId) || other.projectId == projectId)&&const DeepCollectionEquality().equals(other._columns, _columns));
}


@override
int get hashCode => Object.hash(runtimeType,projectId,const DeepCollectionEquality().hash(_columns));

@override
String toString() {
  return 'BoardEntity(projectId: $projectId, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$BoardEntityCopyWith<$Res> implements $BoardEntityCopyWith<$Res> {
  factory _$BoardEntityCopyWith(_BoardEntity value, $Res Function(_BoardEntity) _then) = __$BoardEntityCopyWithImpl;
@override @useResult
$Res call({
 String projectId, List<ColumnEntity> columns
});




}
/// @nodoc
class __$BoardEntityCopyWithImpl<$Res>
    implements _$BoardEntityCopyWith<$Res> {
  __$BoardEntityCopyWithImpl(this._self, this._then);

  final _BoardEntity _self;
  final $Res Function(_BoardEntity) _then;

/// Create a copy of BoardEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectId = null,Object? columns = null,}) {
  return _then(_BoardEntity(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<ColumnEntity>,
  ));
}


}

// dart format on
