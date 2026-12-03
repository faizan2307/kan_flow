// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_column.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateColumnParams {

 BoardEntity get board; String get name; String get colorHex;
/// Create a copy of CreateColumnParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateColumnParamsCopyWith<CreateColumnParams> get copyWith => _$CreateColumnParamsCopyWithImpl<CreateColumnParams>(this as CreateColumnParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateColumnParams&&(identical(other.board, board) || other.board == board)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}


@override
int get hashCode => Object.hash(runtimeType,board,name,colorHex);

@override
String toString() {
  return 'CreateColumnParams(board: $board, name: $name, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class $CreateColumnParamsCopyWith<$Res>  {
  factory $CreateColumnParamsCopyWith(CreateColumnParams value, $Res Function(CreateColumnParams) _then) = _$CreateColumnParamsCopyWithImpl;
@useResult
$Res call({
 BoardEntity board, String name, String colorHex
});


$BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class _$CreateColumnParamsCopyWithImpl<$Res>
    implements $CreateColumnParamsCopyWith<$Res> {
  _$CreateColumnParamsCopyWithImpl(this._self, this._then);

  final CreateColumnParams _self;
  final $Res Function(CreateColumnParams) _then;

/// Create a copy of CreateColumnParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? name = null,Object? colorHex = null,}) {
  return _then(_self.copyWith(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CreateColumnParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardEntityCopyWith<$Res> get board {
  
  return $BoardEntityCopyWith<$Res>(_self.board, (value) {
    return _then(_self.copyWith(board: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateColumnParams].
extension CreateColumnParamsPatterns on CreateColumnParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateColumnParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateColumnParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateColumnParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateColumnParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateColumnParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateColumnParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BoardEntity board,  String name,  String colorHex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateColumnParams() when $default != null:
return $default(_that.board,_that.name,_that.colorHex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BoardEntity board,  String name,  String colorHex)  $default,) {final _that = this;
switch (_that) {
case _CreateColumnParams():
return $default(_that.board,_that.name,_that.colorHex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BoardEntity board,  String name,  String colorHex)?  $default,) {final _that = this;
switch (_that) {
case _CreateColumnParams() when $default != null:
return $default(_that.board,_that.name,_that.colorHex);case _:
  return null;

}
}

}

/// @nodoc


class _CreateColumnParams implements CreateColumnParams {
  const _CreateColumnParams({required this.board, required this.name, this.colorHex = '#94A3B8'});
  

@override final  BoardEntity board;
@override final  String name;
@override@JsonKey() final  String colorHex;

/// Create a copy of CreateColumnParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateColumnParamsCopyWith<_CreateColumnParams> get copyWith => __$CreateColumnParamsCopyWithImpl<_CreateColumnParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateColumnParams&&(identical(other.board, board) || other.board == board)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}


@override
int get hashCode => Object.hash(runtimeType,board,name,colorHex);

@override
String toString() {
  return 'CreateColumnParams(board: $board, name: $name, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class _$CreateColumnParamsCopyWith<$Res> implements $CreateColumnParamsCopyWith<$Res> {
  factory _$CreateColumnParamsCopyWith(_CreateColumnParams value, $Res Function(_CreateColumnParams) _then) = __$CreateColumnParamsCopyWithImpl;
@override @useResult
$Res call({
 BoardEntity board, String name, String colorHex
});


@override $BoardEntityCopyWith<$Res> get board;

}
/// @nodoc
class __$CreateColumnParamsCopyWithImpl<$Res>
    implements _$CreateColumnParamsCopyWith<$Res> {
  __$CreateColumnParamsCopyWithImpl(this._self, this._then);

  final _CreateColumnParams _self;
  final $Res Function(_CreateColumnParams) _then;

/// Create a copy of CreateColumnParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? name = null,Object? colorHex = null,}) {
  return _then(_CreateColumnParams(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as BoardEntity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CreateColumnParams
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
