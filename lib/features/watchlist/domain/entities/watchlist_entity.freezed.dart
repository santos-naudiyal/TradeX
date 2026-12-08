// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watchlist_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchlistEntity {

 int get id; String get name; List<String> get symbols; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of WatchlistEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistEntityCopyWith<WatchlistEntity> get copyWith => _$WatchlistEntityCopyWithImpl<WatchlistEntity>(this as WatchlistEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.symbols, symbols)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(symbols),createdAt,updatedAt);

@override
String toString() {
  return 'WatchlistEntity(id: $id, name: $name, symbols: $symbols, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $WatchlistEntityCopyWith<$Res>  {
  factory $WatchlistEntityCopyWith(WatchlistEntity value, $Res Function(WatchlistEntity) _then) = _$WatchlistEntityCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<String> symbols, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$WatchlistEntityCopyWithImpl<$Res>
    implements $WatchlistEntityCopyWith<$Res> {
  _$WatchlistEntityCopyWithImpl(this._self, this._then);

  final WatchlistEntity _self;
  final $Res Function(WatchlistEntity) _then;

/// Create a copy of WatchlistEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? symbols = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbols: null == symbols ? _self.symbols : symbols // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistEntity].
extension WatchlistEntityPatterns on WatchlistEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistEntity value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<String> symbols,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistEntity() when $default != null:
return $default(_that.id,_that.name,_that.symbols,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<String> symbols,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntity():
return $default(_that.id,_that.name,_that.symbols,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<String> symbols,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntity() when $default != null:
return $default(_that.id,_that.name,_that.symbols,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _WatchlistEntity extends WatchlistEntity {
  const _WatchlistEntity({required this.id, required this.name, required final  List<String> symbols, required this.createdAt, required this.updatedAt}): _symbols = symbols,super._();
  

@override final  int id;
@override final  String name;
 final  List<String> _symbols;
@override List<String> get symbols {
  if (_symbols is EqualUnmodifiableListView) return _symbols;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_symbols);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of WatchlistEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistEntityCopyWith<_WatchlistEntity> get copyWith => __$WatchlistEntityCopyWithImpl<_WatchlistEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._symbols, _symbols)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_symbols),createdAt,updatedAt);

@override
String toString() {
  return 'WatchlistEntity(id: $id, name: $name, symbols: $symbols, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WatchlistEntityCopyWith<$Res> implements $WatchlistEntityCopyWith<$Res> {
  factory _$WatchlistEntityCopyWith(_WatchlistEntity value, $Res Function(_WatchlistEntity) _then) = __$WatchlistEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<String> symbols, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$WatchlistEntityCopyWithImpl<$Res>
    implements _$WatchlistEntityCopyWith<$Res> {
  __$WatchlistEntityCopyWithImpl(this._self, this._then);

  final _WatchlistEntity _self;
  final $Res Function(_WatchlistEntity) _then;

/// Create a copy of WatchlistEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? symbols = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_WatchlistEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbols: null == symbols ? _self._symbols : symbols // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
