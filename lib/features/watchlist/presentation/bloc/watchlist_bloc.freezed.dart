// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watchlist_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchlistEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WatchlistEvent()';
}


}

/// @nodoc
class $WatchlistEventCopyWith<$Res>  {
$WatchlistEventCopyWith(WatchlistEvent _, $Res Function(WatchlistEvent) __);
}


/// Adds pattern-matching-related methods to [WatchlistEvent].
extension WatchlistEventPatterns on WatchlistEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WatchlistStarted value)?  started,TResult Function( _WatchlistsUpdated value)?  watchlistsUpdated,TResult Function( WatchlistSelected value)?  watchlistSelected,TResult Function( WatchlistCreated value)?  watchlistCreated,TResult Function( WatchlistRenamed value)?  watchlistRenamed,TResult Function( WatchlistDeleted value)?  watchlistDeleted,TResult Function( WatchlistStockAdded value)?  stockAdded,TResult Function( WatchlistStockRemoved value)?  stockRemoved,TResult Function( WatchlistStocksReordered value)?  stocksReordered,TResult Function( WatchlistFeedbackCleared value)?  feedbackCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WatchlistStarted() when started != null:
return started(_that);case _WatchlistsUpdated() when watchlistsUpdated != null:
return watchlistsUpdated(_that);case WatchlistSelected() when watchlistSelected != null:
return watchlistSelected(_that);case WatchlistCreated() when watchlistCreated != null:
return watchlistCreated(_that);case WatchlistRenamed() when watchlistRenamed != null:
return watchlistRenamed(_that);case WatchlistDeleted() when watchlistDeleted != null:
return watchlistDeleted(_that);case WatchlistStockAdded() when stockAdded != null:
return stockAdded(_that);case WatchlistStockRemoved() when stockRemoved != null:
return stockRemoved(_that);case WatchlistStocksReordered() when stocksReordered != null:
return stocksReordered(_that);case WatchlistFeedbackCleared() when feedbackCleared != null:
return feedbackCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WatchlistStarted value)  started,required TResult Function( _WatchlistsUpdated value)  watchlistsUpdated,required TResult Function( WatchlistSelected value)  watchlistSelected,required TResult Function( WatchlistCreated value)  watchlistCreated,required TResult Function( WatchlistRenamed value)  watchlistRenamed,required TResult Function( WatchlistDeleted value)  watchlistDeleted,required TResult Function( WatchlistStockAdded value)  stockAdded,required TResult Function( WatchlistStockRemoved value)  stockRemoved,required TResult Function( WatchlistStocksReordered value)  stocksReordered,required TResult Function( WatchlistFeedbackCleared value)  feedbackCleared,}){
final _that = this;
switch (_that) {
case WatchlistStarted():
return started(_that);case _WatchlistsUpdated():
return watchlistsUpdated(_that);case WatchlistSelected():
return watchlistSelected(_that);case WatchlistCreated():
return watchlistCreated(_that);case WatchlistRenamed():
return watchlistRenamed(_that);case WatchlistDeleted():
return watchlistDeleted(_that);case WatchlistStockAdded():
return stockAdded(_that);case WatchlistStockRemoved():
return stockRemoved(_that);case WatchlistStocksReordered():
return stocksReordered(_that);case WatchlistFeedbackCleared():
return feedbackCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WatchlistStarted value)?  started,TResult? Function( _WatchlistsUpdated value)?  watchlistsUpdated,TResult? Function( WatchlistSelected value)?  watchlistSelected,TResult? Function( WatchlistCreated value)?  watchlistCreated,TResult? Function( WatchlistRenamed value)?  watchlistRenamed,TResult? Function( WatchlistDeleted value)?  watchlistDeleted,TResult? Function( WatchlistStockAdded value)?  stockAdded,TResult? Function( WatchlistStockRemoved value)?  stockRemoved,TResult? Function( WatchlistStocksReordered value)?  stocksReordered,TResult? Function( WatchlistFeedbackCleared value)?  feedbackCleared,}){
final _that = this;
switch (_that) {
case WatchlistStarted() when started != null:
return started(_that);case _WatchlistsUpdated() when watchlistsUpdated != null:
return watchlistsUpdated(_that);case WatchlistSelected() when watchlistSelected != null:
return watchlistSelected(_that);case WatchlistCreated() when watchlistCreated != null:
return watchlistCreated(_that);case WatchlistRenamed() when watchlistRenamed != null:
return watchlistRenamed(_that);case WatchlistDeleted() when watchlistDeleted != null:
return watchlistDeleted(_that);case WatchlistStockAdded() when stockAdded != null:
return stockAdded(_that);case WatchlistStockRemoved() when stockRemoved != null:
return stockRemoved(_that);case WatchlistStocksReordered() when stocksReordered != null:
return stocksReordered(_that);case WatchlistFeedbackCleared() when feedbackCleared != null:
return feedbackCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( List<WatchlistEntity> watchlists)?  watchlistsUpdated,TResult Function( int watchlistId)?  watchlistSelected,TResult Function( String name)?  watchlistCreated,TResult Function( int watchlistId,  String name)?  watchlistRenamed,TResult Function( int watchlistId)?  watchlistDeleted,TResult Function( int watchlistId,  String symbol)?  stockAdded,TResult Function( int watchlistId,  String symbol)?  stockRemoved,TResult Function( int watchlistId,  int oldIndex,  int newIndex)?  stocksReordered,TResult Function()?  feedbackCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WatchlistStarted() when started != null:
return started();case _WatchlistsUpdated() when watchlistsUpdated != null:
return watchlistsUpdated(_that.watchlists);case WatchlistSelected() when watchlistSelected != null:
return watchlistSelected(_that.watchlistId);case WatchlistCreated() when watchlistCreated != null:
return watchlistCreated(_that.name);case WatchlistRenamed() when watchlistRenamed != null:
return watchlistRenamed(_that.watchlistId,_that.name);case WatchlistDeleted() when watchlistDeleted != null:
return watchlistDeleted(_that.watchlistId);case WatchlistStockAdded() when stockAdded != null:
return stockAdded(_that.watchlistId,_that.symbol);case WatchlistStockRemoved() when stockRemoved != null:
return stockRemoved(_that.watchlistId,_that.symbol);case WatchlistStocksReordered() when stocksReordered != null:
return stocksReordered(_that.watchlistId,_that.oldIndex,_that.newIndex);case WatchlistFeedbackCleared() when feedbackCleared != null:
return feedbackCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( List<WatchlistEntity> watchlists)  watchlistsUpdated,required TResult Function( int watchlistId)  watchlistSelected,required TResult Function( String name)  watchlistCreated,required TResult Function( int watchlistId,  String name)  watchlistRenamed,required TResult Function( int watchlistId)  watchlistDeleted,required TResult Function( int watchlistId,  String symbol)  stockAdded,required TResult Function( int watchlistId,  String symbol)  stockRemoved,required TResult Function( int watchlistId,  int oldIndex,  int newIndex)  stocksReordered,required TResult Function()  feedbackCleared,}) {final _that = this;
switch (_that) {
case WatchlistStarted():
return started();case _WatchlistsUpdated():
return watchlistsUpdated(_that.watchlists);case WatchlistSelected():
return watchlistSelected(_that.watchlistId);case WatchlistCreated():
return watchlistCreated(_that.name);case WatchlistRenamed():
return watchlistRenamed(_that.watchlistId,_that.name);case WatchlistDeleted():
return watchlistDeleted(_that.watchlistId);case WatchlistStockAdded():
return stockAdded(_that.watchlistId,_that.symbol);case WatchlistStockRemoved():
return stockRemoved(_that.watchlistId,_that.symbol);case WatchlistStocksReordered():
return stocksReordered(_that.watchlistId,_that.oldIndex,_that.newIndex);case WatchlistFeedbackCleared():
return feedbackCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( List<WatchlistEntity> watchlists)?  watchlistsUpdated,TResult? Function( int watchlistId)?  watchlistSelected,TResult? Function( String name)?  watchlistCreated,TResult? Function( int watchlistId,  String name)?  watchlistRenamed,TResult? Function( int watchlistId)?  watchlistDeleted,TResult? Function( int watchlistId,  String symbol)?  stockAdded,TResult? Function( int watchlistId,  String symbol)?  stockRemoved,TResult? Function( int watchlistId,  int oldIndex,  int newIndex)?  stocksReordered,TResult? Function()?  feedbackCleared,}) {final _that = this;
switch (_that) {
case WatchlistStarted() when started != null:
return started();case _WatchlistsUpdated() when watchlistsUpdated != null:
return watchlistsUpdated(_that.watchlists);case WatchlistSelected() when watchlistSelected != null:
return watchlistSelected(_that.watchlistId);case WatchlistCreated() when watchlistCreated != null:
return watchlistCreated(_that.name);case WatchlistRenamed() when watchlistRenamed != null:
return watchlistRenamed(_that.watchlistId,_that.name);case WatchlistDeleted() when watchlistDeleted != null:
return watchlistDeleted(_that.watchlistId);case WatchlistStockAdded() when stockAdded != null:
return stockAdded(_that.watchlistId,_that.symbol);case WatchlistStockRemoved() when stockRemoved != null:
return stockRemoved(_that.watchlistId,_that.symbol);case WatchlistStocksReordered() when stocksReordered != null:
return stocksReordered(_that.watchlistId,_that.oldIndex,_that.newIndex);case WatchlistFeedbackCleared() when feedbackCleared != null:
return feedbackCleared();case _:
  return null;

}
}

}

/// @nodoc


class WatchlistStarted implements WatchlistEvent {
  const WatchlistStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WatchlistEvent.started()';
}


}




/// @nodoc


class _WatchlistsUpdated implements WatchlistEvent {
  const _WatchlistsUpdated(final  List<WatchlistEntity> watchlists): _watchlists = watchlists;
  

 final  List<WatchlistEntity> _watchlists;
 List<WatchlistEntity> get watchlists {
  if (_watchlists is EqualUnmodifiableListView) return _watchlists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_watchlists);
}


/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistsUpdatedCopyWith<_WatchlistsUpdated> get copyWith => __$WatchlistsUpdatedCopyWithImpl<_WatchlistsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistsUpdated&&const DeepCollectionEquality().equals(other._watchlists, _watchlists));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_watchlists));

@override
String toString() {
  return 'WatchlistEvent.watchlistsUpdated(watchlists: $watchlists)';
}


}

/// @nodoc
abstract mixin class _$WatchlistsUpdatedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$WatchlistsUpdatedCopyWith(_WatchlistsUpdated value, $Res Function(_WatchlistsUpdated) _then) = __$WatchlistsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<WatchlistEntity> watchlists
});




}
/// @nodoc
class __$WatchlistsUpdatedCopyWithImpl<$Res>
    implements _$WatchlistsUpdatedCopyWith<$Res> {
  __$WatchlistsUpdatedCopyWithImpl(this._self, this._then);

  final _WatchlistsUpdated _self;
  final $Res Function(_WatchlistsUpdated) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlists = null,}) {
  return _then(_WatchlistsUpdated(
null == watchlists ? _self._watchlists : watchlists // ignore: cast_nullable_to_non_nullable
as List<WatchlistEntity>,
  ));
}


}

/// @nodoc


class WatchlistSelected implements WatchlistEvent {
  const WatchlistSelected(this.watchlistId);
  

 final  int watchlistId;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistSelectedCopyWith<WatchlistSelected> get copyWith => _$WatchlistSelectedCopyWithImpl<WatchlistSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistSelected&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId);

@override
String toString() {
  return 'WatchlistEvent.watchlistSelected(watchlistId: $watchlistId)';
}


}

/// @nodoc
abstract mixin class $WatchlistSelectedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistSelectedCopyWith(WatchlistSelected value, $Res Function(WatchlistSelected) _then) = _$WatchlistSelectedCopyWithImpl;
@useResult
$Res call({
 int watchlistId
});




}
/// @nodoc
class _$WatchlistSelectedCopyWithImpl<$Res>
    implements $WatchlistSelectedCopyWith<$Res> {
  _$WatchlistSelectedCopyWithImpl(this._self, this._then);

  final WatchlistSelected _self;
  final $Res Function(WatchlistSelected) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,}) {
  return _then(WatchlistSelected(
null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WatchlistCreated implements WatchlistEvent {
  const WatchlistCreated(this.name);
  

 final  String name;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistCreatedCopyWith<WatchlistCreated> get copyWith => _$WatchlistCreatedCopyWithImpl<WatchlistCreated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistCreated&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'WatchlistEvent.watchlistCreated(name: $name)';
}


}

/// @nodoc
abstract mixin class $WatchlistCreatedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistCreatedCopyWith(WatchlistCreated value, $Res Function(WatchlistCreated) _then) = _$WatchlistCreatedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$WatchlistCreatedCopyWithImpl<$Res>
    implements $WatchlistCreatedCopyWith<$Res> {
  _$WatchlistCreatedCopyWithImpl(this._self, this._then);

  final WatchlistCreated _self;
  final $Res Function(WatchlistCreated) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(WatchlistCreated(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WatchlistRenamed implements WatchlistEvent {
  const WatchlistRenamed({required this.watchlistId, required this.name});
  

 final  int watchlistId;
 final  String name;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistRenamedCopyWith<WatchlistRenamed> get copyWith => _$WatchlistRenamedCopyWithImpl<WatchlistRenamed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistRenamed&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId,name);

@override
String toString() {
  return 'WatchlistEvent.watchlistRenamed(watchlistId: $watchlistId, name: $name)';
}


}

/// @nodoc
abstract mixin class $WatchlistRenamedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistRenamedCopyWith(WatchlistRenamed value, $Res Function(WatchlistRenamed) _then) = _$WatchlistRenamedCopyWithImpl;
@useResult
$Res call({
 int watchlistId, String name
});




}
/// @nodoc
class _$WatchlistRenamedCopyWithImpl<$Res>
    implements $WatchlistRenamedCopyWith<$Res> {
  _$WatchlistRenamedCopyWithImpl(this._self, this._then);

  final WatchlistRenamed _self;
  final $Res Function(WatchlistRenamed) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,Object? name = null,}) {
  return _then(WatchlistRenamed(
watchlistId: null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WatchlistDeleted implements WatchlistEvent {
  const WatchlistDeleted(this.watchlistId);
  

 final  int watchlistId;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistDeletedCopyWith<WatchlistDeleted> get copyWith => _$WatchlistDeletedCopyWithImpl<WatchlistDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistDeleted&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId);

@override
String toString() {
  return 'WatchlistEvent.watchlistDeleted(watchlistId: $watchlistId)';
}


}

/// @nodoc
abstract mixin class $WatchlistDeletedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistDeletedCopyWith(WatchlistDeleted value, $Res Function(WatchlistDeleted) _then) = _$WatchlistDeletedCopyWithImpl;
@useResult
$Res call({
 int watchlistId
});




}
/// @nodoc
class _$WatchlistDeletedCopyWithImpl<$Res>
    implements $WatchlistDeletedCopyWith<$Res> {
  _$WatchlistDeletedCopyWithImpl(this._self, this._then);

  final WatchlistDeleted _self;
  final $Res Function(WatchlistDeleted) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,}) {
  return _then(WatchlistDeleted(
null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WatchlistStockAdded implements WatchlistEvent {
  const WatchlistStockAdded({required this.watchlistId, required this.symbol});
  

 final  int watchlistId;
 final  String symbol;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistStockAddedCopyWith<WatchlistStockAdded> get copyWith => _$WatchlistStockAddedCopyWithImpl<WatchlistStockAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistStockAdded&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId,symbol);

@override
String toString() {
  return 'WatchlistEvent.stockAdded(watchlistId: $watchlistId, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $WatchlistStockAddedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistStockAddedCopyWith(WatchlistStockAdded value, $Res Function(WatchlistStockAdded) _then) = _$WatchlistStockAddedCopyWithImpl;
@useResult
$Res call({
 int watchlistId, String symbol
});




}
/// @nodoc
class _$WatchlistStockAddedCopyWithImpl<$Res>
    implements $WatchlistStockAddedCopyWith<$Res> {
  _$WatchlistStockAddedCopyWithImpl(this._self, this._then);

  final WatchlistStockAdded _self;
  final $Res Function(WatchlistStockAdded) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,Object? symbol = null,}) {
  return _then(WatchlistStockAdded(
watchlistId: null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WatchlistStockRemoved implements WatchlistEvent {
  const WatchlistStockRemoved({required this.watchlistId, required this.symbol});
  

 final  int watchlistId;
 final  String symbol;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistStockRemovedCopyWith<WatchlistStockRemoved> get copyWith => _$WatchlistStockRemovedCopyWithImpl<WatchlistStockRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistStockRemoved&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId,symbol);

@override
String toString() {
  return 'WatchlistEvent.stockRemoved(watchlistId: $watchlistId, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $WatchlistStockRemovedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistStockRemovedCopyWith(WatchlistStockRemoved value, $Res Function(WatchlistStockRemoved) _then) = _$WatchlistStockRemovedCopyWithImpl;
@useResult
$Res call({
 int watchlistId, String symbol
});




}
/// @nodoc
class _$WatchlistStockRemovedCopyWithImpl<$Res>
    implements $WatchlistStockRemovedCopyWith<$Res> {
  _$WatchlistStockRemovedCopyWithImpl(this._self, this._then);

  final WatchlistStockRemoved _self;
  final $Res Function(WatchlistStockRemoved) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,Object? symbol = null,}) {
  return _then(WatchlistStockRemoved(
watchlistId: null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WatchlistStocksReordered implements WatchlistEvent {
  const WatchlistStocksReordered({required this.watchlistId, required this.oldIndex, required this.newIndex});
  

 final  int watchlistId;
 final  int oldIndex;
 final  int newIndex;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistStocksReorderedCopyWith<WatchlistStocksReordered> get copyWith => _$WatchlistStocksReorderedCopyWithImpl<WatchlistStocksReordered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistStocksReordered&&(identical(other.watchlistId, watchlistId) || other.watchlistId == watchlistId)&&(identical(other.oldIndex, oldIndex) || other.oldIndex == oldIndex)&&(identical(other.newIndex, newIndex) || other.newIndex == newIndex));
}


@override
int get hashCode => Object.hash(runtimeType,watchlistId,oldIndex,newIndex);

@override
String toString() {
  return 'WatchlistEvent.stocksReordered(watchlistId: $watchlistId, oldIndex: $oldIndex, newIndex: $newIndex)';
}


}

/// @nodoc
abstract mixin class $WatchlistStocksReorderedCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory $WatchlistStocksReorderedCopyWith(WatchlistStocksReordered value, $Res Function(WatchlistStocksReordered) _then) = _$WatchlistStocksReorderedCopyWithImpl;
@useResult
$Res call({
 int watchlistId, int oldIndex, int newIndex
});




}
/// @nodoc
class _$WatchlistStocksReorderedCopyWithImpl<$Res>
    implements $WatchlistStocksReorderedCopyWith<$Res> {
  _$WatchlistStocksReorderedCopyWithImpl(this._self, this._then);

  final WatchlistStocksReordered _self;
  final $Res Function(WatchlistStocksReordered) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watchlistId = null,Object? oldIndex = null,Object? newIndex = null,}) {
  return _then(WatchlistStocksReordered(
watchlistId: null == watchlistId ? _self.watchlistId : watchlistId // ignore: cast_nullable_to_non_nullable
as int,oldIndex: null == oldIndex ? _self.oldIndex : oldIndex // ignore: cast_nullable_to_non_nullable
as int,newIndex: null == newIndex ? _self.newIndex : newIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WatchlistFeedbackCleared implements WatchlistEvent {
  const WatchlistFeedbackCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistFeedbackCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WatchlistEvent.feedbackCleared()';
}


}




/// @nodoc
mixin _$WatchlistState {

 bool get isLoading; List<WatchlistEntity> get watchlists; int? get selectedWatchlistId; String? get errorMessage; String? get statusMessage;
/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistStateCopyWith<WatchlistState> get copyWith => _$WatchlistStateCopyWithImpl<WatchlistState>(this as WatchlistState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.watchlists, watchlists)&&(identical(other.selectedWatchlistId, selectedWatchlistId) || other.selectedWatchlistId == selectedWatchlistId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(watchlists),selectedWatchlistId,errorMessage,statusMessage);

@override
String toString() {
  return 'WatchlistState(isLoading: $isLoading, watchlists: $watchlists, selectedWatchlistId: $selectedWatchlistId, errorMessage: $errorMessage, statusMessage: $statusMessage)';
}


}

/// @nodoc
abstract mixin class $WatchlistStateCopyWith<$Res>  {
  factory $WatchlistStateCopyWith(WatchlistState value, $Res Function(WatchlistState) _then) = _$WatchlistStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<WatchlistEntity> watchlists, int? selectedWatchlistId, String? errorMessage, String? statusMessage
});




}
/// @nodoc
class _$WatchlistStateCopyWithImpl<$Res>
    implements $WatchlistStateCopyWith<$Res> {
  _$WatchlistStateCopyWithImpl(this._self, this._then);

  final WatchlistState _self;
  final $Res Function(WatchlistState) _then;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? watchlists = null,Object? selectedWatchlistId = freezed,Object? errorMessage = freezed,Object? statusMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,watchlists: null == watchlists ? _self.watchlists : watchlists // ignore: cast_nullable_to_non_nullable
as List<WatchlistEntity>,selectedWatchlistId: freezed == selectedWatchlistId ? _self.selectedWatchlistId : selectedWatchlistId // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistState].
extension WatchlistStatePatterns on WatchlistState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistState value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistState value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<WatchlistEntity> watchlists,  int? selectedWatchlistId,  String? errorMessage,  String? statusMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
return $default(_that.isLoading,_that.watchlists,_that.selectedWatchlistId,_that.errorMessage,_that.statusMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<WatchlistEntity> watchlists,  int? selectedWatchlistId,  String? errorMessage,  String? statusMessage)  $default,) {final _that = this;
switch (_that) {
case _WatchlistState():
return $default(_that.isLoading,_that.watchlists,_that.selectedWatchlistId,_that.errorMessage,_that.statusMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<WatchlistEntity> watchlists,  int? selectedWatchlistId,  String? errorMessage,  String? statusMessage)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
return $default(_that.isLoading,_that.watchlists,_that.selectedWatchlistId,_that.errorMessage,_that.statusMessage);case _:
  return null;

}
}

}

/// @nodoc


class _WatchlistState extends WatchlistState {
  const _WatchlistState({this.isLoading = true, final  List<WatchlistEntity> watchlists = const <WatchlistEntity>[], this.selectedWatchlistId, this.errorMessage, this.statusMessage}): _watchlists = watchlists,super._();
  

@override@JsonKey() final  bool isLoading;
 final  List<WatchlistEntity> _watchlists;
@override@JsonKey() List<WatchlistEntity> get watchlists {
  if (_watchlists is EqualUnmodifiableListView) return _watchlists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_watchlists);
}

@override final  int? selectedWatchlistId;
@override final  String? errorMessage;
@override final  String? statusMessage;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistStateCopyWith<_WatchlistState> get copyWith => __$WatchlistStateCopyWithImpl<_WatchlistState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._watchlists, _watchlists)&&(identical(other.selectedWatchlistId, selectedWatchlistId) || other.selectedWatchlistId == selectedWatchlistId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_watchlists),selectedWatchlistId,errorMessage,statusMessage);

@override
String toString() {
  return 'WatchlistState(isLoading: $isLoading, watchlists: $watchlists, selectedWatchlistId: $selectedWatchlistId, errorMessage: $errorMessage, statusMessage: $statusMessage)';
}


}

/// @nodoc
abstract mixin class _$WatchlistStateCopyWith<$Res> implements $WatchlistStateCopyWith<$Res> {
  factory _$WatchlistStateCopyWith(_WatchlistState value, $Res Function(_WatchlistState) _then) = __$WatchlistStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<WatchlistEntity> watchlists, int? selectedWatchlistId, String? errorMessage, String? statusMessage
});




}
/// @nodoc
class __$WatchlistStateCopyWithImpl<$Res>
    implements _$WatchlistStateCopyWith<$Res> {
  __$WatchlistStateCopyWithImpl(this._self, this._then);

  final _WatchlistState _self;
  final $Res Function(_WatchlistState) _then;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? watchlists = null,Object? selectedWatchlistId = freezed,Object? errorMessage = freezed,Object? statusMessage = freezed,}) {
  return _then(_WatchlistState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,watchlists: null == watchlists ? _self._watchlists : watchlists // ignore: cast_nullable_to_non_nullable
as List<WatchlistEntity>,selectedWatchlistId: freezed == selectedWatchlistId ? _self.selectedWatchlistId : selectedWatchlistId // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
