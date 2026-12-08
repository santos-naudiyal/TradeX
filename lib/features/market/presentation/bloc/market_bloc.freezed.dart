// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'market_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MarketEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent()';
}


}

/// @nodoc
class $MarketEventCopyWith<$Res>  {
$MarketEventCopyWith(MarketEvent _, $Res Function(MarketEvent) __);
}


/// Adds pattern-matching-related methods to [MarketEvent].
extension MarketEventPatterns on MarketEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarketStarted value)?  started,TResult Function( MarketQuoteUpdated value)?  quoteUpdated,TResult Function( MarketSearchChanged value)?  searchChanged,TResult Function( MarketSortChanged value)?  sortChanged,TResult Function( MarketFrequencyChanged value)?  frequencyChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarketStarted() when started != null:
return started(_that);case MarketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that);case MarketSearchChanged() when searchChanged != null:
return searchChanged(_that);case MarketSortChanged() when sortChanged != null:
return sortChanged(_that);case MarketFrequencyChanged() when frequencyChanged != null:
return frequencyChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarketStarted value)  started,required TResult Function( MarketQuoteUpdated value)  quoteUpdated,required TResult Function( MarketSearchChanged value)  searchChanged,required TResult Function( MarketSortChanged value)  sortChanged,required TResult Function( MarketFrequencyChanged value)  frequencyChanged,}){
final _that = this;
switch (_that) {
case MarketStarted():
return started(_that);case MarketQuoteUpdated():
return quoteUpdated(_that);case MarketSearchChanged():
return searchChanged(_that);case MarketSortChanged():
return sortChanged(_that);case MarketFrequencyChanged():
return frequencyChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarketStarted value)?  started,TResult? Function( MarketQuoteUpdated value)?  quoteUpdated,TResult? Function( MarketSearchChanged value)?  searchChanged,TResult? Function( MarketSortChanged value)?  sortChanged,TResult? Function( MarketFrequencyChanged value)?  frequencyChanged,}){
final _that = this;
switch (_that) {
case MarketStarted() when started != null:
return started(_that);case MarketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that);case MarketSearchChanged() when searchChanged != null:
return searchChanged(_that);case MarketSortChanged() when sortChanged != null:
return sortChanged(_that);case MarketFrequencyChanged() when frequencyChanged != null:
return frequencyChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( StockQuote quote)?  quoteUpdated,TResult Function( String query)?  searchChanged,TResult Function( MarketSortOption sortOption)?  sortChanged,TResult Function( MarketTickFrequency frequency)?  frequencyChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarketStarted() when started != null:
return started();case MarketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that.quote);case MarketSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case MarketSortChanged() when sortChanged != null:
return sortChanged(_that.sortOption);case MarketFrequencyChanged() when frequencyChanged != null:
return frequencyChanged(_that.frequency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( StockQuote quote)  quoteUpdated,required TResult Function( String query)  searchChanged,required TResult Function( MarketSortOption sortOption)  sortChanged,required TResult Function( MarketTickFrequency frequency)  frequencyChanged,}) {final _that = this;
switch (_that) {
case MarketStarted():
return started();case MarketQuoteUpdated():
return quoteUpdated(_that.quote);case MarketSearchChanged():
return searchChanged(_that.query);case MarketSortChanged():
return sortChanged(_that.sortOption);case MarketFrequencyChanged():
return frequencyChanged(_that.frequency);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( StockQuote quote)?  quoteUpdated,TResult? Function( String query)?  searchChanged,TResult? Function( MarketSortOption sortOption)?  sortChanged,TResult? Function( MarketTickFrequency frequency)?  frequencyChanged,}) {final _that = this;
switch (_that) {
case MarketStarted() when started != null:
return started();case MarketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that.quote);case MarketSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case MarketSortChanged() when sortChanged != null:
return sortChanged(_that.sortOption);case MarketFrequencyChanged() when frequencyChanged != null:
return frequencyChanged(_that.frequency);case _:
  return null;

}
}

}

/// @nodoc


class MarketStarted with DiagnosticableTreeMixin implements MarketEvent {
  const MarketStarted();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent.started'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent.started()';
}


}




/// @nodoc


class MarketQuoteUpdated with DiagnosticableTreeMixin implements MarketEvent {
  const MarketQuoteUpdated(this.quote);
  

 final  StockQuote quote;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketQuoteUpdatedCopyWith<MarketQuoteUpdated> get copyWith => _$MarketQuoteUpdatedCopyWithImpl<MarketQuoteUpdated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent.quoteUpdated'))
    ..add(DiagnosticsProperty('quote', quote));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketQuoteUpdated&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode => Object.hash(runtimeType,quote);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent.quoteUpdated(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $MarketQuoteUpdatedCopyWith<$Res> implements $MarketEventCopyWith<$Res> {
  factory $MarketQuoteUpdatedCopyWith(MarketQuoteUpdated value, $Res Function(MarketQuoteUpdated) _then) = _$MarketQuoteUpdatedCopyWithImpl;
@useResult
$Res call({
 StockQuote quote
});


$StockQuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$MarketQuoteUpdatedCopyWithImpl<$Res>
    implements $MarketQuoteUpdatedCopyWith<$Res> {
  _$MarketQuoteUpdatedCopyWithImpl(this._self, this._then);

  final MarketQuoteUpdated _self;
  final $Res Function(MarketQuoteUpdated) _then;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(MarketQuoteUpdated(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as StockQuote,
  ));
}

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockQuoteCopyWith<$Res> get quote {
  
  return $StockQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc


class MarketSearchChanged with DiagnosticableTreeMixin implements MarketEvent {
  const MarketSearchChanged(this.query);
  

 final  String query;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketSearchChangedCopyWith<MarketSearchChanged> get copyWith => _$MarketSearchChangedCopyWithImpl<MarketSearchChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent.searchChanged'))
    ..add(DiagnosticsProperty('query', query));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketSearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $MarketSearchChangedCopyWith<$Res> implements $MarketEventCopyWith<$Res> {
  factory $MarketSearchChangedCopyWith(MarketSearchChanged value, $Res Function(MarketSearchChanged) _then) = _$MarketSearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$MarketSearchChangedCopyWithImpl<$Res>
    implements $MarketSearchChangedCopyWith<$Res> {
  _$MarketSearchChangedCopyWithImpl(this._self, this._then);

  final MarketSearchChanged _self;
  final $Res Function(MarketSearchChanged) _then;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(MarketSearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarketSortChanged with DiagnosticableTreeMixin implements MarketEvent {
  const MarketSortChanged(this.sortOption);
  

 final  MarketSortOption sortOption;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketSortChangedCopyWith<MarketSortChanged> get copyWith => _$MarketSortChangedCopyWithImpl<MarketSortChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent.sortChanged'))
    ..add(DiagnosticsProperty('sortOption', sortOption));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketSortChanged&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption));
}


@override
int get hashCode => Object.hash(runtimeType,sortOption);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent.sortChanged(sortOption: $sortOption)';
}


}

/// @nodoc
abstract mixin class $MarketSortChangedCopyWith<$Res> implements $MarketEventCopyWith<$Res> {
  factory $MarketSortChangedCopyWith(MarketSortChanged value, $Res Function(MarketSortChanged) _then) = _$MarketSortChangedCopyWithImpl;
@useResult
$Res call({
 MarketSortOption sortOption
});




}
/// @nodoc
class _$MarketSortChangedCopyWithImpl<$Res>
    implements $MarketSortChangedCopyWith<$Res> {
  _$MarketSortChangedCopyWithImpl(this._self, this._then);

  final MarketSortChanged _self;
  final $Res Function(MarketSortChanged) _then;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortOption = null,}) {
  return _then(MarketSortChanged(
null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as MarketSortOption,
  ));
}


}

/// @nodoc


class MarketFrequencyChanged with DiagnosticableTreeMixin implements MarketEvent {
  const MarketFrequencyChanged(this.frequency);
  

 final  MarketTickFrequency frequency;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketFrequencyChangedCopyWith<MarketFrequencyChanged> get copyWith => _$MarketFrequencyChangedCopyWithImpl<MarketFrequencyChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketEvent.frequencyChanged'))
    ..add(DiagnosticsProperty('frequency', frequency));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketFrequencyChanged&&(identical(other.frequency, frequency) || other.frequency == frequency));
}


@override
int get hashCode => Object.hash(runtimeType,frequency);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketEvent.frequencyChanged(frequency: $frequency)';
}


}

/// @nodoc
abstract mixin class $MarketFrequencyChangedCopyWith<$Res> implements $MarketEventCopyWith<$Res> {
  factory $MarketFrequencyChangedCopyWith(MarketFrequencyChanged value, $Res Function(MarketFrequencyChanged) _then) = _$MarketFrequencyChangedCopyWithImpl;
@useResult
$Res call({
 MarketTickFrequency frequency
});




}
/// @nodoc
class _$MarketFrequencyChangedCopyWithImpl<$Res>
    implements $MarketFrequencyChangedCopyWith<$Res> {
  _$MarketFrequencyChangedCopyWithImpl(this._self, this._then);

  final MarketFrequencyChanged _self;
  final $Res Function(MarketFrequencyChanged) _then;

/// Create a copy of MarketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? frequency = null,}) {
  return _then(MarketFrequencyChanged(
null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as MarketTickFrequency,
  ));
}


}

/// @nodoc
mixin _$MarketState implements DiagnosticableTreeMixin {

 Map<String, StockQuote> get quotes; List<String> get visibleSymbols; MarketTickFrequency get frequency; String get searchQuery; MarketSortOption get sortOption; int get totalTicks;
/// Create a copy of MarketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketStateCopyWith<MarketState> get copyWith => _$MarketStateCopyWithImpl<MarketState>(this as MarketState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketState'))
    ..add(DiagnosticsProperty('quotes', quotes))..add(DiagnosticsProperty('visibleSymbols', visibleSymbols))..add(DiagnosticsProperty('frequency', frequency))..add(DiagnosticsProperty('searchQuery', searchQuery))..add(DiagnosticsProperty('sortOption', sortOption))..add(DiagnosticsProperty('totalTicks', totalTicks));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketState&&const DeepCollectionEquality().equals(other.quotes, quotes)&&const DeepCollectionEquality().equals(other.visibleSymbols, visibleSymbols)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption)&&(identical(other.totalTicks, totalTicks) || other.totalTicks == totalTicks));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(quotes),const DeepCollectionEquality().hash(visibleSymbols),frequency,searchQuery,sortOption,totalTicks);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketState(quotes: $quotes, visibleSymbols: $visibleSymbols, frequency: $frequency, searchQuery: $searchQuery, sortOption: $sortOption, totalTicks: $totalTicks)';
}


}

/// @nodoc
abstract mixin class $MarketStateCopyWith<$Res>  {
  factory $MarketStateCopyWith(MarketState value, $Res Function(MarketState) _then) = _$MarketStateCopyWithImpl;
@useResult
$Res call({
 Map<String, StockQuote> quotes, List<String> visibleSymbols, MarketTickFrequency frequency, String searchQuery, MarketSortOption sortOption, int totalTicks
});




}
/// @nodoc
class _$MarketStateCopyWithImpl<$Res>
    implements $MarketStateCopyWith<$Res> {
  _$MarketStateCopyWithImpl(this._self, this._then);

  final MarketState _self;
  final $Res Function(MarketState) _then;

/// Create a copy of MarketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quotes = null,Object? visibleSymbols = null,Object? frequency = null,Object? searchQuery = null,Object? sortOption = null,Object? totalTicks = null,}) {
  return _then(_self.copyWith(
quotes: null == quotes ? _self.quotes : quotes // ignore: cast_nullable_to_non_nullable
as Map<String, StockQuote>,visibleSymbols: null == visibleSymbols ? _self.visibleSymbols : visibleSymbols // ignore: cast_nullable_to_non_nullable
as List<String>,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as MarketTickFrequency,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as MarketSortOption,totalTicks: null == totalTicks ? _self.totalTicks : totalTicks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketState].
extension MarketStatePatterns on MarketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketState value)  $default,){
final _that = this;
switch (_that) {
case _MarketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketState value)?  $default,){
final _that = this;
switch (_that) {
case _MarketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, StockQuote> quotes,  List<String> visibleSymbols,  MarketTickFrequency frequency,  String searchQuery,  MarketSortOption sortOption,  int totalTicks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketState() when $default != null:
return $default(_that.quotes,_that.visibleSymbols,_that.frequency,_that.searchQuery,_that.sortOption,_that.totalTicks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, StockQuote> quotes,  List<String> visibleSymbols,  MarketTickFrequency frequency,  String searchQuery,  MarketSortOption sortOption,  int totalTicks)  $default,) {final _that = this;
switch (_that) {
case _MarketState():
return $default(_that.quotes,_that.visibleSymbols,_that.frequency,_that.searchQuery,_that.sortOption,_that.totalTicks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, StockQuote> quotes,  List<String> visibleSymbols,  MarketTickFrequency frequency,  String searchQuery,  MarketSortOption sortOption,  int totalTicks)?  $default,) {final _that = this;
switch (_that) {
case _MarketState() when $default != null:
return $default(_that.quotes,_that.visibleSymbols,_that.frequency,_that.searchQuery,_that.sortOption,_that.totalTicks);case _:
  return null;

}
}

}

/// @nodoc


class _MarketState extends MarketState with DiagnosticableTreeMixin {
  const _MarketState({required final  Map<String, StockQuote> quotes, required final  List<String> visibleSymbols, required this.frequency, required this.searchQuery, required this.sortOption, required this.totalTicks}): _quotes = quotes,_visibleSymbols = visibleSymbols,super._();
  

 final  Map<String, StockQuote> _quotes;
@override Map<String, StockQuote> get quotes {
  if (_quotes is EqualUnmodifiableMapView) return _quotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_quotes);
}

 final  List<String> _visibleSymbols;
@override List<String> get visibleSymbols {
  if (_visibleSymbols is EqualUnmodifiableListView) return _visibleSymbols;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visibleSymbols);
}

@override final  MarketTickFrequency frequency;
@override final  String searchQuery;
@override final  MarketSortOption sortOption;
@override final  int totalTicks;

/// Create a copy of MarketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketStateCopyWith<_MarketState> get copyWith => __$MarketStateCopyWithImpl<_MarketState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'MarketState'))
    ..add(DiagnosticsProperty('quotes', quotes))..add(DiagnosticsProperty('visibleSymbols', visibleSymbols))..add(DiagnosticsProperty('frequency', frequency))..add(DiagnosticsProperty('searchQuery', searchQuery))..add(DiagnosticsProperty('sortOption', sortOption))..add(DiagnosticsProperty('totalTicks', totalTicks));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketState&&const DeepCollectionEquality().equals(other._quotes, _quotes)&&const DeepCollectionEquality().equals(other._visibleSymbols, _visibleSymbols)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption)&&(identical(other.totalTicks, totalTicks) || other.totalTicks == totalTicks));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_quotes),const DeepCollectionEquality().hash(_visibleSymbols),frequency,searchQuery,sortOption,totalTicks);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'MarketState(quotes: $quotes, visibleSymbols: $visibleSymbols, frequency: $frequency, searchQuery: $searchQuery, sortOption: $sortOption, totalTicks: $totalTicks)';
}


}

/// @nodoc
abstract mixin class _$MarketStateCopyWith<$Res> implements $MarketStateCopyWith<$Res> {
  factory _$MarketStateCopyWith(_MarketState value, $Res Function(_MarketState) _then) = __$MarketStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, StockQuote> quotes, List<String> visibleSymbols, MarketTickFrequency frequency, String searchQuery, MarketSortOption sortOption, int totalTicks
});




}
/// @nodoc
class __$MarketStateCopyWithImpl<$Res>
    implements _$MarketStateCopyWith<$Res> {
  __$MarketStateCopyWithImpl(this._self, this._then);

  final _MarketState _self;
  final $Res Function(_MarketState) _then;

/// Create a copy of MarketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quotes = null,Object? visibleSymbols = null,Object? frequency = null,Object? searchQuery = null,Object? sortOption = null,Object? totalTicks = null,}) {
  return _then(_MarketState(
quotes: null == quotes ? _self._quotes : quotes // ignore: cast_nullable_to_non_nullable
as Map<String, StockQuote>,visibleSymbols: null == visibleSymbols ? _self._visibleSymbols : visibleSymbols // ignore: cast_nullable_to_non_nullable
as List<String>,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as MarketTickFrequency,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as MarketSortOption,totalTicks: null == totalTicks ? _self.totalTicks : totalTicks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
