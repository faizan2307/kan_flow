// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rename_column.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RenameColumnParams {

 BoardEntity get board; String get columnId; String get name;
/// Create a copy of RenameColumnParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RenameColumnParamsCopyWith<RenameColumnParams> get copyWith => _$RenameColumnParamsCopyWithImpl<RenameColumnParams>(this as RenameColumnParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RenameColumnParams&&(identical(other.board, board) || other.board == board)&&(identical(other.columnId, columnId) || other.columnId == columnId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,board,columnId,name);

@override
String toString() {
  return 'RenameColumnParams(board: $board, columnId: $columnId, name: $name)';
}


}

/// @nodoc
abstract mixin class $RenameColumnParamsCopyWith<$Res>  {
  factory $RenameColumnParamsCopyWith(RenameColumnParams value, $Res Function(RenameColumnParams) _then) = _$RenameColumnParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String columnId, String name
});


$BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class _$RenameColumnParamsCopyWithImpl<$Res>
    implements $RenameColumnParamsCopyWith<$Res> {
  _$RenameColumnParamsCopyWithImpl(this._self, this._then);

  final RenameColumnParams _self;
  final $Res Function(RenameColumnParams) _then;

/// Create a copy of RenameColumnParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? columnId = null,Object? name = null,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,columnId: null == columnId ? _self.columnId : columnId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of RenameColumnParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}


/// Adds pattern-matching-related methods to [RenameColumnParams].
extension RenameColumnParamsPatterns on RenameColumnParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RenameColumnParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RenameColumnParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RenameColumnParams value)  $default,){
final _that = this;
switch (_that) {
case _RenameColumnParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RenameColumnParams value)?  $default,){
final _that = this;
switch (_that) {
case _RenameColumnParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String columnId,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RenameColumnParams() when $default != null:
return $default(_that.board,_that.columnId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String columnId,  String name)  $default,) {final _that = this;
switch (_that) {
case _RenameColumnParams():
return $default(_that.board,_that.columnId,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String columnId,  String name)?  $default,) {final _that = this;
switch (_that) {
case _RenameColumnParams() when $default != null:
return $default(_that.board,_that.columnId,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _RenameColumnParams implements RenameColumnParams {
  const _RenameColumnParams({required this.board, required this.columnId, required this.name});
  

@override final  BoardEntity board;
@override final  String columnId;
@override final  String name;

/// Create a copy of RenameColumnParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenameColumnParamsCopyWith<_RenameColumnParams> get copyWith => __$RenameColumnParamsCopyWithImpl<_RenameColumnParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RenameColumnParams&&(identical(other.board, board) || other.board == board)&&(identical(other.columnId, columnId) || other.columnId == columnId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,board,columnId,name);

@override
String toString() {
  return 'RenameColumnParams(board: $board, columnId: $columnId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RenameColumnParamsCopyWith<$Res> implements $RenameColumnParamsCopyWith<$Res> {
  factory _$RenameColumnParamsCopyWith(_RenameColumnParams value, $Res Function(_RenameColumnParams) _then) = __$RenameColumnParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String columnId, String name
});


@override $BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class __$RenameColumnParamsCopyWithImpl<$Res>
    implements _$RenameColumnParamsCopyWith<$Res> {
  __$RenameColumnParamsCopyWithImpl(this._self, this._then);

  final _RenameColumnParams _self;
  final $Res Function(_RenameColumnParams) _then;

/// Create a copy of RenameColumnParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? columnId = null,Object? name = null,}) {
  return _then(_RenameColumnParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,columnId: null == columnId ? _self.columnId : columnId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of RenameColumnParams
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
