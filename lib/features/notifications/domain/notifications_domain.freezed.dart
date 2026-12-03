// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_domain.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEntity {

 String get id; NotificationType get type; String get title; String get body; String get projectId; String get projectName; String? get taskId; bool get isRead; DateTime get createdAt;
/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationEntityCopyWith<NotificationEntity> get copyWith => _$NotificationEntityCopyWithImpl<NotificationEntity>(this as NotificationEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,body,projectId,projectName,taskId,isRead,createdAt);

@override
String toString() {
  return 'NotificationEntity(id: $id, type: $type, title: $title, body: $body, projectId: $projectId, projectName: $projectName, taskId: $taskId, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $NotificationEntityCopyWith<$Res>  {
  factory $NotificationEntityCopyWith(NotificationEntity value, $Res Function(NotificationEntity) _then) = _$NotificationEntityCopyWithImpl;
@useResult
$Res call({
 String id, NotificationType type, String title, String body, String projectId, String projectName, String? taskId, bool isRead, DateTime createdAt
});




}
/// @nodoc
class _$NotificationEntityCopyWithImpl<$Res>
    implements $NotificationEntityCopyWith<$Res> {
  _$NotificationEntityCopyWithImpl(this._self, this._then);

  final NotificationEntity _self;
  final $Res Function(NotificationEntity) _then;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? projectId = null,Object? projectName = null,Object? taskId = freezed,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationEntity].
extension NotificationEntityPatterns on NotificationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationEntity value)  $default,){
final _that = this;
switch (_that) {
case _NotificationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId,  bool isRead,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId,  bool isRead,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _NotificationEntity():
return $default(_that.id,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId,  bool isRead,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId,_that.isRead,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationEntity extends NotificationEntity {
  const _NotificationEntity({required this.id, required this.type, required this.title, required this.body, required this.projectId, required this.projectName, this.taskId, this.isRead = false, required this.createdAt}): super._();
  

@override final  String id;
@override final  NotificationType type;
@override final  String title;
@override final  String body;
@override final  String projectId;
@override final  String projectName;
@override final  String? taskId;
@override@JsonKey() final  bool isRead;
@override final  DateTime createdAt;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationEntityCopyWith<_NotificationEntity> get copyWith => __$NotificationEntityCopyWithImpl<_NotificationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,body,projectId,projectName,taskId,isRead,createdAt);

@override
String toString() {
  return 'NotificationEntity(id: $id, type: $type, title: $title, body: $body, projectId: $projectId, projectName: $projectName, taskId: $taskId, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$NotificationEntityCopyWith<$Res> implements $NotificationEntityCopyWith<$Res> {
  factory _$NotificationEntityCopyWith(_NotificationEntity value, $Res Function(_NotificationEntity) _then) = __$NotificationEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, NotificationType type, String title, String body, String projectId, String projectName, String? taskId, bool isRead, DateTime createdAt
});




}
/// @nodoc
class __$NotificationEntityCopyWithImpl<$Res>
    implements _$NotificationEntityCopyWith<$Res> {
  __$NotificationEntityCopyWithImpl(this._self, this._then);

  final _NotificationEntity _self;
  final $Res Function(_NotificationEntity) _then;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? projectId = null,Object? projectName = null,Object? taskId = freezed,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_NotificationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$WatchNotificationsParams {

 String get userId;
/// Create a copy of WatchNotificationsParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchNotificationsParamsCopyWith<WatchNotificationsParams> get copyWith => _$WatchNotificationsParamsCopyWithImpl<WatchNotificationsParams>(this as WatchNotificationsParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchNotificationsParams&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'WatchNotificationsParams(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $WatchNotificationsParamsCopyWith<$Res>  {
  factory $WatchNotificationsParamsCopyWith(WatchNotificationsParams value, $Res Function(WatchNotificationsParams) _then) = _$WatchNotificationsParamsCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$WatchNotificationsParamsCopyWithImpl<$Res>
    implements $WatchNotificationsParamsCopyWith<$Res> {
  _$WatchNotificationsParamsCopyWithImpl(this._self, this._then);

  final WatchNotificationsParams _self;
  final $Res Function(WatchNotificationsParams) _then;

/// Create a copy of WatchNotificationsParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchNotificationsParams].
extension WatchNotificationsParamsPatterns on WatchNotificationsParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchNotificationsParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchNotificationsParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchNotificationsParams value)  $default,){
final _that = this;
switch (_that) {
case _WatchNotificationsParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchNotificationsParams value)?  $default,){
final _that = this;
switch (_that) {
case _WatchNotificationsParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchNotificationsParams() when $default != null:
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId)  $default,) {final _that = this;
switch (_that) {
case _WatchNotificationsParams():
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId)?  $default,) {final _that = this;
switch (_that) {
case _WatchNotificationsParams() when $default != null:
return $default(_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchNotificationsParams implements WatchNotificationsParams {
  const _WatchNotificationsParams({required this.userId});
  

@override final  String userId;

/// Create a copy of WatchNotificationsParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchNotificationsParamsCopyWith<_WatchNotificationsParams> get copyWith => __$WatchNotificationsParamsCopyWithImpl<_WatchNotificationsParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchNotificationsParams&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'WatchNotificationsParams(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$WatchNotificationsParamsCopyWith<$Res> implements $WatchNotificationsParamsCopyWith<$Res> {
  factory _$WatchNotificationsParamsCopyWith(_WatchNotificationsParams value, $Res Function(_WatchNotificationsParams) _then) = __$WatchNotificationsParamsCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$WatchNotificationsParamsCopyWithImpl<$Res>
    implements _$WatchNotificationsParamsCopyWith<$Res> {
  __$WatchNotificationsParamsCopyWithImpl(this._self, this._then);

  final _WatchNotificationsParams _self;
  final $Res Function(_WatchNotificationsParams) _then;

/// Create a copy of WatchNotificationsParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_WatchNotificationsParams(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CreateNotificationParams {

 String get recipientUserId; NotificationType get type; String get title; String get body; String get projectId; String get projectName; String? get taskId;
/// Create a copy of CreateNotificationParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNotificationParamsCopyWith<CreateNotificationParams> get copyWith => _$CreateNotificationParamsCopyWithImpl<CreateNotificationParams>(this as CreateNotificationParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNotificationParams&&(identical(other.recipientUserId, recipientUserId) || other.recipientUserId == recipientUserId)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,recipientUserId,type,title,body,projectId,projectName,taskId);

@override
String toString() {
  return 'CreateNotificationParams(recipientUserId: $recipientUserId, type: $type, title: $title, body: $body, projectId: $projectId, projectName: $projectName, taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class $CreateNotificationParamsCopyWith<$Res>  {
  factory $CreateNotificationParamsCopyWith(CreateNotificationParams value, $Res Function(CreateNotificationParams) _then) = _$CreateNotificationParamsCopyWithImpl;
@useResult
$Res call({
 String recipientUserId, NotificationType type, String title, String body, String projectId, String projectName, String? taskId
});




}
/// @nodoc
class _$CreateNotificationParamsCopyWithImpl<$Res>
    implements $CreateNotificationParamsCopyWith<$Res> {
  _$CreateNotificationParamsCopyWithImpl(this._self, this._then);

  final CreateNotificationParams _self;
  final $Res Function(CreateNotificationParams) _then;

/// Create a copy of CreateNotificationParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipientUserId = null,Object? type = null,Object? title = null,Object? body = null,Object? projectId = null,Object? projectName = null,Object? taskId = freezed,}) {
  return _then(_self.copyWith(
recipientUserId: null == recipientUserId ? _self.recipientUserId : recipientUserId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateNotificationParams].
extension CreateNotificationParamsPatterns on CreateNotificationParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateNotificationParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateNotificationParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateNotificationParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateNotificationParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateNotificationParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateNotificationParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipientUserId,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateNotificationParams() when $default != null:
return $default(_that.recipientUserId,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipientUserId,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId)  $default,) {final _that = this;
switch (_that) {
case _CreateNotificationParams():
return $default(_that.recipientUserId,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipientUserId,  NotificationType type,  String title,  String body,  String projectId,  String projectName,  String? taskId)?  $default,) {final _that = this;
switch (_that) {
case _CreateNotificationParams() when $default != null:
return $default(_that.recipientUserId,_that.type,_that.title,_that.body,_that.projectId,_that.projectName,_that.taskId);case _:
  return null;

}
}

}

/// @nodoc


class _CreateNotificationParams implements CreateNotificationParams {
  const _CreateNotificationParams({required this.recipientUserId, required this.type, required this.title, required this.body, required this.projectId, required this.projectName, this.taskId});
  

@override final  String recipientUserId;
@override final  NotificationType type;
@override final  String title;
@override final  String body;
@override final  String projectId;
@override final  String projectName;
@override final  String? taskId;

/// Create a copy of CreateNotificationParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateNotificationParamsCopyWith<_CreateNotificationParams> get copyWith => __$CreateNotificationParamsCopyWithImpl<_CreateNotificationParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateNotificationParams&&(identical(other.recipientUserId, recipientUserId) || other.recipientUserId == recipientUserId)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,recipientUserId,type,title,body,projectId,projectName,taskId);

@override
String toString() {
  return 'CreateNotificationParams(recipientUserId: $recipientUserId, type: $type, title: $title, body: $body, projectId: $projectId, projectName: $projectName, taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$CreateNotificationParamsCopyWith<$Res> implements $CreateNotificationParamsCopyWith<$Res> {
  factory _$CreateNotificationParamsCopyWith(_CreateNotificationParams value, $Res Function(_CreateNotificationParams) _then) = __$CreateNotificationParamsCopyWithImpl;
@override @useResult
$Res call({
 String recipientUserId, NotificationType type, String title, String body, String projectId, String projectName, String? taskId
});




}
/// @nodoc
class __$CreateNotificationParamsCopyWithImpl<$Res>
    implements _$CreateNotificationParamsCopyWith<$Res> {
  __$CreateNotificationParamsCopyWithImpl(this._self, this._then);

  final _CreateNotificationParams _self;
  final $Res Function(_CreateNotificationParams) _then;

/// Create a copy of CreateNotificationParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipientUserId = null,Object? type = null,Object? title = null,Object? body = null,Object? projectId = null,Object? projectName = null,Object? taskId = freezed,}) {
  return _then(_CreateNotificationParams(
recipientUserId: null == recipientUserId ? _self.recipientUserId : recipientUserId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MarkNotificationReadParams {

 String get userId; String get notificationId;
/// Create a copy of MarkNotificationReadParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkNotificationReadParamsCopyWith<MarkNotificationReadParams> get copyWith => _$MarkNotificationReadParamsCopyWithImpl<MarkNotificationReadParams>(this as MarkNotificationReadParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkNotificationReadParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,userId,notificationId);

@override
String toString() {
  return 'MarkNotificationReadParams(userId: $userId, notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class $MarkNotificationReadParamsCopyWith<$Res>  {
  factory $MarkNotificationReadParamsCopyWith(MarkNotificationReadParams value, $Res Function(MarkNotificationReadParams) _then) = _$MarkNotificationReadParamsCopyWithImpl;
@useResult
$Res call({
 String userId, String notificationId
});




}
/// @nodoc
class _$MarkNotificationReadParamsCopyWithImpl<$Res>
    implements $MarkNotificationReadParamsCopyWith<$Res> {
  _$MarkNotificationReadParamsCopyWithImpl(this._self, this._then);

  final MarkNotificationReadParams _self;
  final $Res Function(MarkNotificationReadParams) _then;

/// Create a copy of MarkNotificationReadParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? notificationId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,notificationId: null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkNotificationReadParams].
extension MarkNotificationReadParamsPatterns on MarkNotificationReadParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkNotificationReadParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkNotificationReadParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkNotificationReadParams value)  $default,){
final _that = this;
switch (_that) {
case _MarkNotificationReadParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkNotificationReadParams value)?  $default,){
final _that = this;
switch (_that) {
case _MarkNotificationReadParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String notificationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkNotificationReadParams() when $default != null:
return $default(_that.userId,_that.notificationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String notificationId)  $default,) {final _that = this;
switch (_that) {
case _MarkNotificationReadParams():
return $default(_that.userId,_that.notificationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String notificationId)?  $default,) {final _that = this;
switch (_that) {
case _MarkNotificationReadParams() when $default != null:
return $default(_that.userId,_that.notificationId);case _:
  return null;

}
}

}

/// @nodoc


class _MarkNotificationReadParams implements MarkNotificationReadParams {
  const _MarkNotificationReadParams({required this.userId, required this.notificationId});
  

@override final  String userId;
@override final  String notificationId;

/// Create a copy of MarkNotificationReadParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkNotificationReadParamsCopyWith<_MarkNotificationReadParams> get copyWith => __$MarkNotificationReadParamsCopyWithImpl<_MarkNotificationReadParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkNotificationReadParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,userId,notificationId);

@override
String toString() {
  return 'MarkNotificationReadParams(userId: $userId, notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class _$MarkNotificationReadParamsCopyWith<$Res> implements $MarkNotificationReadParamsCopyWith<$Res> {
  factory _$MarkNotificationReadParamsCopyWith(_MarkNotificationReadParams value, $Res Function(_MarkNotificationReadParams) _then) = __$MarkNotificationReadParamsCopyWithImpl;
@override @useResult
$Res call({
 String userId, String notificationId
});




}
/// @nodoc
class __$MarkNotificationReadParamsCopyWithImpl<$Res>
    implements _$MarkNotificationReadParamsCopyWith<$Res> {
  __$MarkNotificationReadParamsCopyWithImpl(this._self, this._then);

  final _MarkNotificationReadParams _self;
  final $Res Function(_MarkNotificationReadParams) _then;

/// Create a copy of MarkNotificationReadParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? notificationId = null,}) {
  return _then(_MarkNotificationReadParams(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,notificationId: null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MarkAllNotificationsReadParams {

 String get userId;
/// Create a copy of MarkAllNotificationsReadParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllNotificationsReadParamsCopyWith<MarkAllNotificationsReadParams> get copyWith => _$MarkAllNotificationsReadParamsCopyWithImpl<MarkAllNotificationsReadParams>(this as MarkAllNotificationsReadParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllNotificationsReadParams&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'MarkAllNotificationsReadParams(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $MarkAllNotificationsReadParamsCopyWith<$Res>  {
  factory $MarkAllNotificationsReadParamsCopyWith(MarkAllNotificationsReadParams value, $Res Function(MarkAllNotificationsReadParams) _then) = _$MarkAllNotificationsReadParamsCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$MarkAllNotificationsReadParamsCopyWithImpl<$Res>
    implements $MarkAllNotificationsReadParamsCopyWith<$Res> {
  _$MarkAllNotificationsReadParamsCopyWithImpl(this._self, this._then);

  final MarkAllNotificationsReadParams _self;
  final $Res Function(MarkAllNotificationsReadParams) _then;

/// Create a copy of MarkAllNotificationsReadParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkAllNotificationsReadParams].
extension MarkAllNotificationsReadParamsPatterns on MarkAllNotificationsReadParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkAllNotificationsReadParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkAllNotificationsReadParams value)  $default,){
final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkAllNotificationsReadParams value)?  $default,){
final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams() when $default != null:
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId)  $default,) {final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams():
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId)?  $default,) {final _that = this;
switch (_that) {
case _MarkAllNotificationsReadParams() when $default != null:
return $default(_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _MarkAllNotificationsReadParams implements MarkAllNotificationsReadParams {
  const _MarkAllNotificationsReadParams({required this.userId});
  

@override final  String userId;

/// Create a copy of MarkAllNotificationsReadParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAllNotificationsReadParamsCopyWith<_MarkAllNotificationsReadParams> get copyWith => __$MarkAllNotificationsReadParamsCopyWithImpl<_MarkAllNotificationsReadParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllNotificationsReadParams&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'MarkAllNotificationsReadParams(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$MarkAllNotificationsReadParamsCopyWith<$Res> implements $MarkAllNotificationsReadParamsCopyWith<$Res> {
  factory _$MarkAllNotificationsReadParamsCopyWith(_MarkAllNotificationsReadParams value, $Res Function(_MarkAllNotificationsReadParams) _then) = __$MarkAllNotificationsReadParamsCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$MarkAllNotificationsReadParamsCopyWithImpl<$Res>
    implements _$MarkAllNotificationsReadParamsCopyWith<$Res> {
  __$MarkAllNotificationsReadParamsCopyWithImpl(this._self, this._then);

  final _MarkAllNotificationsReadParams _self;
  final $Res Function(_MarkAllNotificationsReadParams) _then;

/// Create a copy of MarkAllNotificationsReadParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_MarkAllNotificationsReadParams(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
