// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent()';
}


}

/// @nodoc
class $NotificationsEventCopyWith<$Res>  {
$NotificationsEventCopyWith(NotificationsEvent _, $Res Function(NotificationsEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationsEvent].
extension NotificationsEventPatterns on NotificationsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationsStarted value)?  started,TResult Function( NotificationsFeedUpdated value)?  feedUpdated,TResult Function( NotificationsMarkReadRequested value)?  markReadRequested,TResult Function( NotificationsMarkAllReadRequested value)?  markAllReadRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationsStarted() when started != null:
return started(_that);case NotificationsFeedUpdated() when feedUpdated != null:
return feedUpdated(_that);case NotificationsMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that);case NotificationsMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationsStarted value)  started,required TResult Function( NotificationsFeedUpdated value)  feedUpdated,required TResult Function( NotificationsMarkReadRequested value)  markReadRequested,required TResult Function( NotificationsMarkAllReadRequested value)  markAllReadRequested,}){
final _that = this;
switch (_that) {
case NotificationsStarted():
return started(_that);case NotificationsFeedUpdated():
return feedUpdated(_that);case NotificationsMarkReadRequested():
return markReadRequested(_that);case NotificationsMarkAllReadRequested():
return markAllReadRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationsStarted value)?  started,TResult? Function( NotificationsFeedUpdated value)?  feedUpdated,TResult? Function( NotificationsMarkReadRequested value)?  markReadRequested,TResult? Function( NotificationsMarkAllReadRequested value)?  markAllReadRequested,}){
final _that = this;
switch (_that) {
case NotificationsStarted() when started != null:
return started(_that);case NotificationsFeedUpdated() when feedUpdated != null:
return feedUpdated(_that);case NotificationsMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that);case NotificationsMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Either<Failure, List<NotificationEntity>> result)?  feedUpdated,TResult Function( String notificationId)?  markReadRequested,TResult Function()?  markAllReadRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationsStarted() when started != null:
return started();case NotificationsFeedUpdated() when feedUpdated != null:
return feedUpdated(_that.result);case NotificationsMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that.notificationId);case NotificationsMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Either<Failure, List<NotificationEntity>> result)  feedUpdated,required TResult Function( String notificationId)  markReadRequested,required TResult Function()  markAllReadRequested,}) {final _that = this;
switch (_that) {
case NotificationsStarted():
return started();case NotificationsFeedUpdated():
return feedUpdated(_that.result);case NotificationsMarkReadRequested():
return markReadRequested(_that.notificationId);case NotificationsMarkAllReadRequested():
return markAllReadRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Either<Failure, List<NotificationEntity>> result)?  feedUpdated,TResult? Function( String notificationId)?  markReadRequested,TResult? Function()?  markAllReadRequested,}) {final _that = this;
switch (_that) {
case NotificationsStarted() when started != null:
return started();case NotificationsFeedUpdated() when feedUpdated != null:
return feedUpdated(_that.result);case NotificationsMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that.notificationId);case NotificationsMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested();case _:
  return null;

}
}

}

/// @nodoc


class NotificationsStarted implements NotificationsEvent {
  const NotificationsStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent.started()';
}


}




/// @nodoc


class NotificationsFeedUpdated implements NotificationsEvent {
  const NotificationsFeedUpdated(this.result);
  

 final  Either<Failure, List<NotificationEntity>> result;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsFeedUpdatedCopyWith<NotificationsFeedUpdated> get copyWith => _$NotificationsFeedUpdatedCopyWithImpl<NotificationsFeedUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsFeedUpdated&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'NotificationsEvent.feedUpdated(result: $result)';
}


}

/// @nodoc
abstract mixin class $NotificationsFeedUpdatedCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory $NotificationsFeedUpdatedCopyWith(NotificationsFeedUpdated value, $Res Function(NotificationsFeedUpdated) _then) = _$NotificationsFeedUpdatedCopyWithImpl;
@useResult
$Res call({
 Either<Failure, List<NotificationEntity>> result
});




}
/// @nodoc
class _$NotificationsFeedUpdatedCopyWithImpl<$Res>
    implements $NotificationsFeedUpdatedCopyWith<$Res> {
  _$NotificationsFeedUpdatedCopyWithImpl(this._self, this._then);

  final NotificationsFeedUpdated _self;
  final $Res Function(NotificationsFeedUpdated) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(NotificationsFeedUpdated(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, List<NotificationEntity>>,
  ));
}


}

/// @nodoc


class NotificationsMarkReadRequested implements NotificationsEvent {
  const NotificationsMarkReadRequested(this.notificationId);
  

 final  String notificationId;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsMarkReadRequestedCopyWith<NotificationsMarkReadRequested> get copyWith => _$NotificationsMarkReadRequestedCopyWithImpl<NotificationsMarkReadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsMarkReadRequested&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,notificationId);

@override
String toString() {
  return 'NotificationsEvent.markReadRequested(notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class $NotificationsMarkReadRequestedCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory $NotificationsMarkReadRequestedCopyWith(NotificationsMarkReadRequested value, $Res Function(NotificationsMarkReadRequested) _then) = _$NotificationsMarkReadRequestedCopyWithImpl;
@useResult
$Res call({
 String notificationId
});




}
/// @nodoc
class _$NotificationsMarkReadRequestedCopyWithImpl<$Res>
    implements $NotificationsMarkReadRequestedCopyWith<$Res> {
  _$NotificationsMarkReadRequestedCopyWithImpl(this._self, this._then);

  final NotificationsMarkReadRequested _self;
  final $Res Function(NotificationsMarkReadRequested) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notificationId = null,}) {
  return _then(NotificationsMarkReadRequested(
null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NotificationsMarkAllReadRequested implements NotificationsEvent {
  const NotificationsMarkAllReadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsMarkAllReadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent.markAllReadRequested()';
}


}




/// @nodoc
mixin _$NotificationsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState()';
}


}

/// @nodoc
class $NotificationsStateCopyWith<$Res>  {
$NotificationsStateCopyWith(NotificationsState _, $Res Function(NotificationsState) __);
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationsLoading value)?  loading,TResult Function( NotificationsLoaded value)?  loaded,TResult Function( NotificationsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading(_that);case NotificationsLoaded() when loaded != null:
return loaded(_that);case NotificationsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationsLoading value)  loading,required TResult Function( NotificationsLoaded value)  loaded,required TResult Function( NotificationsError value)  error,}){
final _that = this;
switch (_that) {
case NotificationsLoading():
return loading(_that);case NotificationsLoaded():
return loaded(_that);case NotificationsError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationsLoading value)?  loading,TResult? Function( NotificationsLoaded value)?  loaded,TResult? Function( NotificationsError value)?  error,}){
final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading(_that);case NotificationsLoaded() when loaded != null:
return loaded(_that);case NotificationsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<NotificationEntity> notifications)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading();case NotificationsLoaded() when loaded != null:
return loaded(_that.notifications);case NotificationsError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<NotificationEntity> notifications)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case NotificationsLoading():
return loading();case NotificationsLoaded():
return loaded(_that.notifications);case NotificationsError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<NotificationEntity> notifications)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading();case NotificationsLoaded() when loaded != null:
return loaded(_that.notifications);case NotificationsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class NotificationsLoading extends NotificationsState {
  const NotificationsLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState.loading()';
}


}




/// @nodoc


class NotificationsLoaded extends NotificationsState {
  const NotificationsLoaded({required final  List<NotificationEntity> notifications}): _notifications = notifications,super._();
  

 final  List<NotificationEntity> _notifications;
 List<NotificationEntity> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}


/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsLoadedCopyWith<NotificationsLoaded> get copyWith => _$NotificationsLoadedCopyWithImpl<NotificationsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsLoaded&&const DeepCollectionEquality().equals(other._notifications, _notifications));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notifications));

@override
String toString() {
  return 'NotificationsState.loaded(notifications: $notifications)';
}


}

/// @nodoc
abstract mixin class $NotificationsLoadedCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory $NotificationsLoadedCopyWith(NotificationsLoaded value, $Res Function(NotificationsLoaded) _then) = _$NotificationsLoadedCopyWithImpl;
@useResult
$Res call({
 List<NotificationEntity> notifications
});




}
/// @nodoc
class _$NotificationsLoadedCopyWithImpl<$Res>
    implements $NotificationsLoadedCopyWith<$Res> {
  _$NotificationsLoadedCopyWithImpl(this._self, this._then);

  final NotificationsLoaded _self;
  final $Res Function(NotificationsLoaded) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notifications = null,}) {
  return _then(NotificationsLoaded(
notifications: null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,
  ));
}


}

/// @nodoc


class NotificationsError extends NotificationsState {
  const NotificationsError(this.message): super._();
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsErrorCopyWith<NotificationsError> get copyWith => _$NotificationsErrorCopyWithImpl<NotificationsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $NotificationsErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory $NotificationsErrorCopyWith(NotificationsError value, $Res Function(NotificationsError) _then) = _$NotificationsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$NotificationsErrorCopyWithImpl<$Res>
    implements $NotificationsErrorCopyWith<$Res> {
  _$NotificationsErrorCopyWithImpl(this._self, this._then);

  final NotificationsError _self;
  final $Res Function(NotificationsError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(NotificationsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
