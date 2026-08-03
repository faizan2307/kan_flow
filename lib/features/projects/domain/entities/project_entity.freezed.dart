// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectMemberEntity {

 String get userId; String get name; String get email; String? get photoUrl; ProjectRole get role; DateTime get joinedAt;
/// Create a copy of ProjectMemberEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectMemberEntityCopyWith<ProjectMemberEntity> get copyWith => _$ProjectMemberEntityCopyWithImpl<ProjectMemberEntity>(this as ProjectMemberEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectMemberEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.role, role) || other.role == role)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt));
}


@override
int get hashCode => Object.hash(runtimeType,userId,name,email,photoUrl,role,joinedAt);

@override
String toString() {
  return 'ProjectMemberEntity(userId: $userId, name: $name, email: $email, photoUrl: $photoUrl, role: $role, joinedAt: $joinedAt)';
}


}

/// @nodoc
abstract mixin class $ProjectMemberEntityCopyWith<$Res>  {
  factory $ProjectMemberEntityCopyWith(ProjectMemberEntity value, $Res Function(ProjectMemberEntity) _then) = _$ProjectMemberEntityCopyWithImpl;
@useResult
$Res call({
 String userId, String name, String email, String? photoUrl, ProjectRole role, DateTime joinedAt
});




}
/// @nodoc
class _$ProjectMemberEntityCopyWithImpl<$Res>
    implements $ProjectMemberEntityCopyWith<$Res> {
  _$ProjectMemberEntityCopyWithImpl(this._self, this._then);

  final ProjectMemberEntity _self;
  final $Res Function(ProjectMemberEntity) _then;

/// Create a copy of ProjectMemberEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? name = null,Object? email = null,Object? photoUrl = freezed,Object? role = null,Object? joinedAt = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ProjectRole,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectMemberEntity].
extension ProjectMemberEntityPatterns on ProjectMemberEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectMemberEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectMemberEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectMemberEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProjectMemberEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectMemberEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectMemberEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String name,  String email,  String? photoUrl,  ProjectRole role,  DateTime joinedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectMemberEntity() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.photoUrl,_that.role,_that.joinedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String name,  String email,  String? photoUrl,  ProjectRole role,  DateTime joinedAt)  $default,) {final _that = this;
switch (_that) {
case _ProjectMemberEntity():
return $default(_that.userId,_that.name,_that.email,_that.photoUrl,_that.role,_that.joinedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String name,  String email,  String? photoUrl,  ProjectRole role,  DateTime joinedAt)?  $default,) {final _that = this;
switch (_that) {
case _ProjectMemberEntity() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.photoUrl,_that.role,_that.joinedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ProjectMemberEntity extends ProjectMemberEntity {
  const _ProjectMemberEntity({required this.userId, required this.name, required this.email, this.photoUrl, required this.role, required this.joinedAt}): super._();
  

@override final  String userId;
@override final  String name;
@override final  String email;
@override final  String? photoUrl;
@override final  ProjectRole role;
@override final  DateTime joinedAt;

/// Create a copy of ProjectMemberEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectMemberEntityCopyWith<_ProjectMemberEntity> get copyWith => __$ProjectMemberEntityCopyWithImpl<_ProjectMemberEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectMemberEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.role, role) || other.role == role)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt));
}


@override
int get hashCode => Object.hash(runtimeType,userId,name,email,photoUrl,role,joinedAt);

@override
String toString() {
  return 'ProjectMemberEntity(userId: $userId, name: $name, email: $email, photoUrl: $photoUrl, role: $role, joinedAt: $joinedAt)';
}


}

/// @nodoc
abstract mixin class _$ProjectMemberEntityCopyWith<$Res> implements $ProjectMemberEntityCopyWith<$Res> {
  factory _$ProjectMemberEntityCopyWith(_ProjectMemberEntity value, $Res Function(_ProjectMemberEntity) _then) = __$ProjectMemberEntityCopyWithImpl;
@override @useResult
$Res call({
 String userId, String name, String email, String? photoUrl, ProjectRole role, DateTime joinedAt
});




}
/// @nodoc
class __$ProjectMemberEntityCopyWithImpl<$Res>
    implements _$ProjectMemberEntityCopyWith<$Res> {
  __$ProjectMemberEntityCopyWithImpl(this._self, this._then);

  final _ProjectMemberEntity _self;
  final $Res Function(_ProjectMemberEntity) _then;

/// Create a copy of ProjectMemberEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? name = null,Object? email = null,Object? photoUrl = freezed,Object? role = null,Object? joinedAt = null,}) {
  return _then(_ProjectMemberEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ProjectRole,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ProjectEntity {

 String get id; String get name; String? get description; String get colorHex; String get ownerId; List<String> get memberIds; List<ProjectMemberEntity> get members; DateTime get createdAt; DateTime get updatedAt; int get taskCount;
/// Create a copy of ProjectEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<ProjectEntity> get copyWith => _$ProjectEntityCopyWithImpl<ProjectEntity>(this as ProjectEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&const DeepCollectionEquality().equals(other.memberIds, memberIds)&&const DeepCollectionEquality().equals(other.members, members)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.taskCount, taskCount) || other.taskCount == taskCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,colorHex,ownerId,const DeepCollectionEquality().hash(memberIds),const DeepCollectionEquality().hash(members),createdAt,updatedAt,taskCount);

@override
String toString() {
  return 'ProjectEntity(id: $id, name: $name, description: $description, colorHex: $colorHex, ownerId: $ownerId, memberIds: $memberIds, members: $members, createdAt: $createdAt, updatedAt: $updatedAt, taskCount: $taskCount)';
}


}

/// @nodoc
abstract mixin class $ProjectEntityCopyWith<$Res>  {
  factory $ProjectEntityCopyWith(ProjectEntity value, $Res Function(ProjectEntity) _then) = _$ProjectEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String colorHex, String ownerId, List<String> memberIds, List<ProjectMemberEntity> members, DateTime createdAt, DateTime updatedAt, int taskCount
});




}
/// @nodoc
class _$ProjectEntityCopyWithImpl<$Res>
    implements $ProjectEntityCopyWith<$Res> {
  _$ProjectEntityCopyWithImpl(this._self, this._then);

  final ProjectEntity _self;
  final $Res Function(ProjectEntity) _then;

/// Create a copy of ProjectEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? colorHex = null,Object? ownerId = null,Object? memberIds = null,Object? members = null,Object? createdAt = null,Object? updatedAt = null,Object? taskCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<ProjectMemberEntity>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,taskCount: null == taskCount ? _self.taskCount : taskCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectEntity].
extension ProjectEntityPatterns on ProjectEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProjectEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String colorHex,  String ownerId,  List<String> memberIds,  List<ProjectMemberEntity> members,  DateTime createdAt,  DateTime updatedAt,  int taskCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.colorHex,_that.ownerId,_that.memberIds,_that.members,_that.createdAt,_that.updatedAt,_that.taskCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String colorHex,  String ownerId,  List<String> memberIds,  List<ProjectMemberEntity> members,  DateTime createdAt,  DateTime updatedAt,  int taskCount)  $default,) {final _that = this;
switch (_that) {
case _ProjectEntity():
return $default(_that.id,_that.name,_that.description,_that.colorHex,_that.ownerId,_that.memberIds,_that.members,_that.createdAt,_that.updatedAt,_that.taskCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String colorHex,  String ownerId,  List<String> memberIds,  List<ProjectMemberEntity> members,  DateTime createdAt,  DateTime updatedAt,  int taskCount)?  $default,) {final _that = this;
switch (_that) {
case _ProjectEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.colorHex,_that.ownerId,_that.memberIds,_that.members,_that.createdAt,_that.updatedAt,_that.taskCount);case _:
  return null;

}
}

}

/// @nodoc


class _ProjectEntity extends ProjectEntity {
  const _ProjectEntity({required this.id, required this.name, this.description, this.colorHex = '#6366F1', required this.ownerId, required final  List<String> memberIds, required final  List<ProjectMemberEntity> members, required this.createdAt, required this.updatedAt, this.taskCount = 0}): _memberIds = memberIds,_members = members,super._();
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey() final  String colorHex;
@override final  String ownerId;
 final  List<String> _memberIds;
@override List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}

 final  List<ProjectMemberEntity> _members;
@override List<ProjectMemberEntity> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  int taskCount;

/// Create a copy of ProjectEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectEntityCopyWith<_ProjectEntity> get copyWith => __$ProjectEntityCopyWithImpl<_ProjectEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds)&&const DeepCollectionEquality().equals(other._members, _members)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.taskCount, taskCount) || other.taskCount == taskCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,colorHex,ownerId,const DeepCollectionEquality().hash(_memberIds),const DeepCollectionEquality().hash(_members),createdAt,updatedAt,taskCount);

@override
String toString() {
  return 'ProjectEntity(id: $id, name: $name, description: $description, colorHex: $colorHex, ownerId: $ownerId, memberIds: $memberIds, members: $members, createdAt: $createdAt, updatedAt: $updatedAt, taskCount: $taskCount)';
}


}

/// @nodoc
abstract mixin class _$ProjectEntityCopyWith<$Res> implements $ProjectEntityCopyWith<$Res> {
  factory _$ProjectEntityCopyWith(_ProjectEntity value, $Res Function(_ProjectEntity) _then) = __$ProjectEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String colorHex, String ownerId, List<String> memberIds, List<ProjectMemberEntity> members, DateTime createdAt, DateTime updatedAt, int taskCount
});




}
/// @nodoc
class __$ProjectEntityCopyWithImpl<$Res>
    implements _$ProjectEntityCopyWith<$Res> {
  __$ProjectEntityCopyWithImpl(this._self, this._then);

  final _ProjectEntity _self;
  final $Res Function(_ProjectEntity) _then;

/// Create a copy of ProjectEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? colorHex = null,Object? ownerId = null,Object? memberIds = null,Object? members = null,Object? createdAt = null,Object? updatedAt = null,Object? taskCount = null,}) {
  return _then(_ProjectEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<ProjectMemberEntity>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,taskCount: null == taskCount ? _self.taskCount : taskCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
