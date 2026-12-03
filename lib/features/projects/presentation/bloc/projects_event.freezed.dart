// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectsEvent()';
}


}

/// @nodoc
class $ProjectsEventCopyWith<$Res>  {
$ProjectsEventCopyWith(ProjectsEvent _, $Res Function(ProjectsEvent) __);
}


/// Adds pattern-matching-related methods to [ProjectsEvent].
extension ProjectsEventPatterns on ProjectsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProjectStarted value)?  started,TResult Function( ProjectsUpdated value)?  projectsUpdated,TResult Function( ProjectsCreateRequested value)?  createRequested,TResult Function( ProjectsDeleteRequested value)?  deleteRequested,TResult Function( ProjectsUpdateRequested value)?  updateRequested,TResult Function( ProjectsActionErrorCleared value)?  actionErrorCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProjectStarted() when started != null:
return started(_that);case ProjectsUpdated() when projectsUpdated != null:
return projectsUpdated(_that);case ProjectsCreateRequested() when createRequested != null:
return createRequested(_that);case ProjectsDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case ProjectsUpdateRequested() when updateRequested != null:
return updateRequested(_that);case ProjectsActionErrorCleared() when actionErrorCleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProjectStarted value)  started,required TResult Function( ProjectsUpdated value)  projectsUpdated,required TResult Function( ProjectsCreateRequested value)  createRequested,required TResult Function( ProjectsDeleteRequested value)  deleteRequested,required TResult Function( ProjectsUpdateRequested value)  updateRequested,required TResult Function( ProjectsActionErrorCleared value)  actionErrorCleared,}){
final _that = this;
switch (_that) {
case ProjectStarted():
return started(_that);case ProjectsUpdated():
return projectsUpdated(_that);case ProjectsCreateRequested():
return createRequested(_that);case ProjectsDeleteRequested():
return deleteRequested(_that);case ProjectsUpdateRequested():
return updateRequested(_that);case ProjectsActionErrorCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProjectStarted value)?  started,TResult? Function( ProjectsUpdated value)?  projectsUpdated,TResult? Function( ProjectsCreateRequested value)?  createRequested,TResult? Function( ProjectsDeleteRequested value)?  deleteRequested,TResult? Function( ProjectsUpdateRequested value)?  updateRequested,TResult? Function( ProjectsActionErrorCleared value)?  actionErrorCleared,}){
final _that = this;
switch (_that) {
case ProjectStarted() when started != null:
return started(_that);case ProjectsUpdated() when projectsUpdated != null:
return projectsUpdated(_that);case ProjectsCreateRequested() when createRequested != null:
return createRequested(_that);case ProjectsDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case ProjectsUpdateRequested() when updateRequested != null:
return updateRequested(_that);case ProjectsActionErrorCleared() when actionErrorCleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId)?  started,TResult Function( Either<Failure, List<ProjectEntity>> result)?  projectsUpdated,TResult Function( String name,  String? description,  String colorHex)?  createRequested,TResult Function( ProjectEntity project)?  deleteRequested,TResult Function( ProjectEntity project,  String name,  String? description,  String colorHex)?  updateRequested,TResult Function()?  actionErrorCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProjectStarted() when started != null:
return started(_that.userId);case ProjectsUpdated() when projectsUpdated != null:
return projectsUpdated(_that.result);case ProjectsCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.description,_that.colorHex);case ProjectsDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.project);case ProjectsUpdateRequested() when updateRequested != null:
return updateRequested(_that.project,_that.name,_that.description,_that.colorHex);case ProjectsActionErrorCleared() when actionErrorCleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId)  started,required TResult Function( Either<Failure, List<ProjectEntity>> result)  projectsUpdated,required TResult Function( String name,  String? description,  String colorHex)  createRequested,required TResult Function( ProjectEntity project)  deleteRequested,required TResult Function( ProjectEntity project,  String name,  String? description,  String colorHex)  updateRequested,required TResult Function()  actionErrorCleared,}) {final _that = this;
switch (_that) {
case ProjectStarted():
return started(_that.userId);case ProjectsUpdated():
return projectsUpdated(_that.result);case ProjectsCreateRequested():
return createRequested(_that.name,_that.description,_that.colorHex);case ProjectsDeleteRequested():
return deleteRequested(_that.project);case ProjectsUpdateRequested():
return updateRequested(_that.project,_that.name,_that.description,_that.colorHex);case ProjectsActionErrorCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId)?  started,TResult? Function( Either<Failure, List<ProjectEntity>> result)?  projectsUpdated,TResult? Function( String name,  String? description,  String colorHex)?  createRequested,TResult? Function( ProjectEntity project)?  deleteRequested,TResult? Function( ProjectEntity project,  String name,  String? description,  String colorHex)?  updateRequested,TResult? Function()?  actionErrorCleared,}) {final _that = this;
switch (_that) {
case ProjectStarted() when started != null:
return started(_that.userId);case ProjectsUpdated() when projectsUpdated != null:
return projectsUpdated(_that.result);case ProjectsCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.description,_that.colorHex);case ProjectsDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.project);case ProjectsUpdateRequested() when updateRequested != null:
return updateRequested(_that.project,_that.name,_that.description,_that.colorHex);case ProjectsActionErrorCleared() when actionErrorCleared != null:
return actionErrorCleared();case _:
  return null;

}
}

}

/// @nodoc


class ProjectStarted implements ProjectsEvent {
  const ProjectStarted({required this.userId});
  

 final  String userId;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectStartedCopyWith<ProjectStarted> get copyWith => _$ProjectStartedCopyWithImpl<ProjectStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectStarted&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ProjectsEvent.started(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $ProjectStartedCopyWith<$Res> implements $ProjectsEventCopyWith<$Res> {
  factory $ProjectStartedCopyWith(ProjectStarted value, $Res Function(ProjectStarted) _then) = _$ProjectStartedCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$ProjectStartedCopyWithImpl<$Res>
    implements $ProjectStartedCopyWith<$Res> {
  _$ProjectStartedCopyWithImpl(this._self, this._then);

  final ProjectStarted _self;
  final $Res Function(ProjectStarted) _then;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(ProjectStarted(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProjectsUpdated implements ProjectsEvent {
  const ProjectsUpdated(this.result);
  

 final  Either<Failure, List<ProjectEntity>> result;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectsUpdatedCopyWith<ProjectsUpdated> get copyWith => _$ProjectsUpdatedCopyWithImpl<ProjectsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsUpdated&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'ProjectsEvent.projectsUpdated(result: $result)';
}


}

/// @nodoc
abstract mixin class $ProjectsUpdatedCopyWith<$Res> implements $ProjectsEventCopyWith<$Res> {
  factory $ProjectsUpdatedCopyWith(ProjectsUpdated value, $Res Function(ProjectsUpdated) _then) = _$ProjectsUpdatedCopyWithImpl;
@useResult
$Res call({
 Either<Failure, List<ProjectEntity>> result
});




}
/// @nodoc
class _$ProjectsUpdatedCopyWithImpl<$Res>
    implements $ProjectsUpdatedCopyWith<$Res> {
  _$ProjectsUpdatedCopyWithImpl(this._self, this._then);

  final ProjectsUpdated _self;
  final $Res Function(ProjectsUpdated) _then;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(ProjectsUpdated(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, List<ProjectEntity>>,
  ));
}


}

/// @nodoc


class ProjectsCreateRequested implements ProjectsEvent {
  const ProjectsCreateRequested({required this.name, this.description, required this.colorHex});
  

 final  String name;
 final  String? description;
 final  String colorHex;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectsCreateRequestedCopyWith<ProjectsCreateRequested> get copyWith => _$ProjectsCreateRequestedCopyWithImpl<ProjectsCreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsCreateRequested&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}


@override
int get hashCode => Object.hash(runtimeType,name,description,colorHex);

@override
String toString() {
  return 'ProjectsEvent.createRequested(name: $name, description: $description, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class $ProjectsCreateRequestedCopyWith<$Res> implements $ProjectsEventCopyWith<$Res> {
  factory $ProjectsCreateRequestedCopyWith(ProjectsCreateRequested value, $Res Function(ProjectsCreateRequested) _then) = _$ProjectsCreateRequestedCopyWithImpl;
@useResult
$Res call({
 String name, String? description, String colorHex
});




}
/// @nodoc
class _$ProjectsCreateRequestedCopyWithImpl<$Res>
    implements $ProjectsCreateRequestedCopyWith<$Res> {
  _$ProjectsCreateRequestedCopyWithImpl(this._self, this._then);

  final ProjectsCreateRequested _self;
  final $Res Function(ProjectsCreateRequested) _then;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? colorHex = null,}) {
  return _then(ProjectsCreateRequested(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProjectsDeleteRequested implements ProjectsEvent {
  const ProjectsDeleteRequested({required this.project});
  

 final  ProjectEntity project;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectsDeleteRequestedCopyWith<ProjectsDeleteRequested> get copyWith => _$ProjectsDeleteRequestedCopyWithImpl<ProjectsDeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsDeleteRequested&&(identical(other.project, project) || other.project == project));
}


@override
int get hashCode => Object.hash(runtimeType,project);

@override
String toString() {
  return 'ProjectsEvent.deleteRequested(project: $project)';
}


}

/// @nodoc
abstract mixin class $ProjectsDeleteRequestedCopyWith<$Res> implements $ProjectsEventCopyWith<$Res> {
  factory $ProjectsDeleteRequestedCopyWith(ProjectsDeleteRequested value, $Res Function(ProjectsDeleteRequested) _then) = _$ProjectsDeleteRequestedCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project
});


$ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class _$ProjectsDeleteRequestedCopyWithImpl<$Res>
    implements $ProjectsDeleteRequestedCopyWith<$Res> {
  _$ProjectsDeleteRequestedCopyWithImpl(this._self, this._then);

  final ProjectsDeleteRequested _self;
  final $Res Function(ProjectsDeleteRequested) _then;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? project = null,}) {
  return _then(ProjectsDeleteRequested(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,
  ));
}

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

/// @nodoc


class ProjectsUpdateRequested implements ProjectsEvent {
  const ProjectsUpdateRequested({required this.project, required this.name, this.description, required this.colorHex});
  

 final  ProjectEntity project;
 final  String name;
 final  String? description;
 final  String colorHex;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectsUpdateRequestedCopyWith<ProjectsUpdateRequested> get copyWith => _$ProjectsUpdateRequestedCopyWithImpl<ProjectsUpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsUpdateRequested&&(identical(other.project, project) || other.project == project)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}


@override
int get hashCode => Object.hash(runtimeType,project,name,description,colorHex);

@override
String toString() {
  return 'ProjectsEvent.updateRequested(project: $project, name: $name, description: $description, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class $ProjectsUpdateRequestedCopyWith<$Res> implements $ProjectsEventCopyWith<$Res> {
  factory $ProjectsUpdateRequestedCopyWith(ProjectsUpdateRequested value, $Res Function(ProjectsUpdateRequested) _then) = _$ProjectsUpdateRequestedCopyWithImpl;
@useResult
$Res call({
 ProjectEntity project, String name, String? description, String colorHex
});


$ProjectEntityCopyWith<$Res> get project;

}
/// @nodoc
class _$ProjectsUpdateRequestedCopyWithImpl<$Res>
    implements $ProjectsUpdateRequestedCopyWith<$Res> {
  _$ProjectsUpdateRequestedCopyWithImpl(this._self, this._then);

  final ProjectsUpdateRequested _self;
  final $Res Function(ProjectsUpdateRequested) _then;

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? project = null,Object? name = null,Object? description = freezed,Object? colorHex = null,}) {
  return _then(ProjectsUpdateRequested(
project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as ProjectEntity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ProjectsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectEntityCopyWith<$Res> get project {
  
  return $ProjectEntityCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

/// @nodoc


class ProjectsActionErrorCleared implements ProjectsEvent {
  const ProjectsActionErrorCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectsActionErrorCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectsEvent.actionErrorCleared()';
}


}




// dart format on
