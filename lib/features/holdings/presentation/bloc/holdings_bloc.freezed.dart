// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holdings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HoldingsEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsEvent()';
}


}

/// @nodoc
class $HoldingsEventCopyWith<$Res>  {
$HoldingsEventCopyWith(HoldingsEvent _, $Res Function(HoldingsEvent) __);
}


/// Adds pattern-matching-related methods to [HoldingsEvent].
extension HoldingsEventPatterns on HoldingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HoldingsStarted value)?  started,TResult Function( _HoldingsUpdated value)?  holdingsUpdated,TResult Function( _HoldingsMarketQuoteUpdated value)?  marketQuoteUpdated,TResult Function( HoldingsSortChanged value)?  sortChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HoldingsStarted() when started != null:
return started(_that);case _HoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that);case _HoldingsMarketQuoteUpdated() when marketQuoteUpdated != null:
return marketQuoteUpdated(_that);case HoldingsSortChanged() when sortChanged != null:
return sortChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HoldingsStarted value)  started,required TResult Function( _HoldingsUpdated value)  holdingsUpdated,required TResult Function( _HoldingsMarketQuoteUpdated value)  marketQuoteUpdated,required TResult Function( HoldingsSortChanged value)  sortChanged,}){
final _that = this;
switch (_that) {
case HoldingsStarted():
return started(_that);case _HoldingsUpdated():
return holdingsUpdated(_that);case _HoldingsMarketQuoteUpdated():
return marketQuoteUpdated(_that);case HoldingsSortChanged():
return sortChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HoldingsStarted value)?  started,TResult? Function( _HoldingsUpdated value)?  holdingsUpdated,TResult? Function( _HoldingsMarketQuoteUpdated value)?  marketQuoteUpdated,TResult? Function( HoldingsSortChanged value)?  sortChanged,}){
final _that = this;
switch (_that) {
case HoldingsStarted() when started != null:
return started(_that);case _HoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that);case _HoldingsMarketQuoteUpdated() when marketQuoteUpdated != null:
return marketQuoteUpdated(_that);case HoldingsSortChanged() when sortChanged != null:
return sortChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( List<HoldingEntity> holdings)?  holdingsUpdated,TResult Function( StockQuote quote)?  marketQuoteUpdated,TResult Function( HoldingsSortOption sortOption)?  sortChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HoldingsStarted() when started != null:
return started();case _HoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that.holdings);case _HoldingsMarketQuoteUpdated() when marketQuoteUpdated != null:
return marketQuoteUpdated(_that.quote);case HoldingsSortChanged() when sortChanged != null:
return sortChanged(_that.sortOption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( List<HoldingEntity> holdings)  holdingsUpdated,required TResult Function( StockQuote quote)  marketQuoteUpdated,required TResult Function( HoldingsSortOption sortOption)  sortChanged,}) {final _that = this;
switch (_that) {
case HoldingsStarted():
return started();case _HoldingsUpdated():
return holdingsUpdated(_that.holdings);case _HoldingsMarketQuoteUpdated():
return marketQuoteUpdated(_that.quote);case HoldingsSortChanged():
return sortChanged(_that.sortOption);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( List<HoldingEntity> holdings)?  holdingsUpdated,TResult? Function( StockQuote quote)?  marketQuoteUpdated,TResult? Function( HoldingsSortOption sortOption)?  sortChanged,}) {final _that = this;
switch (_that) {
case HoldingsStarted() when started != null:
return started();case _HoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that.holdings);case _HoldingsMarketQuoteUpdated() when marketQuoteUpdated != null:
return marketQuoteUpdated(_that.quote);case HoldingsSortChanged() when sortChanged != null:
return sortChanged(_that.sortOption);case _:
  return null;

}
}

}

/// @nodoc


class HoldingsStarted with DiagnosticableTreeMixin implements HoldingsEvent {
  const HoldingsStarted();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsEvent.started'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsEvent.started()';
}


}




/// @nodoc


class _HoldingsUpdated with DiagnosticableTreeMixin implements HoldingsEvent {
  const _HoldingsUpdated(final  List<HoldingEntity> holdings): _holdings = holdings;
  

 final  List<HoldingEntity> _holdings;
 List<HoldingEntity> get holdings {
  if (_holdings is EqualUnmodifiableListView) return _holdings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holdings);
}


/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldingsUpdatedCopyWith<_HoldingsUpdated> get copyWith => __$HoldingsUpdatedCopyWithImpl<_HoldingsUpdated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsEvent.holdingsUpdated'))
    ..add(DiagnosticsProperty('holdings', holdings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HoldingsUpdated&&const DeepCollectionEquality().equals(other._holdings, _holdings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_holdings));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsEvent.holdingsUpdated(holdings: $holdings)';
}


}

/// @nodoc
abstract mixin class _$HoldingsUpdatedCopyWith<$Res> implements $HoldingsEventCopyWith<$Res> {
  factory _$HoldingsUpdatedCopyWith(_HoldingsUpdated value, $Res Function(_HoldingsUpdated) _then) = __$HoldingsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<HoldingEntity> holdings
});




}
/// @nodoc
class __$HoldingsUpdatedCopyWithImpl<$Res>
    implements _$HoldingsUpdatedCopyWith<$Res> {
  __$HoldingsUpdatedCopyWithImpl(this._self, this._then);

  final _HoldingsUpdated _self;
  final $Res Function(_HoldingsUpdated) _then;

/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? holdings = null,}) {
  return _then(_HoldingsUpdated(
null == holdings ? _self._holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<HoldingEntity>,
  ));
}


}

/// @nodoc


class _HoldingsMarketQuoteUpdated with DiagnosticableTreeMixin implements HoldingsEvent {
  const _HoldingsMarketQuoteUpdated(this.quote);
  

 final  StockQuote quote;

/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldingsMarketQuoteUpdatedCopyWith<_HoldingsMarketQuoteUpdated> get copyWith => __$HoldingsMarketQuoteUpdatedCopyWithImpl<_HoldingsMarketQuoteUpdated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsEvent.marketQuoteUpdated'))
    ..add(DiagnosticsProperty('quote', quote));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HoldingsMarketQuoteUpdated&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode => Object.hash(runtimeType,quote);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsEvent.marketQuoteUpdated(quote: $quote)';
}


}

/// @nodoc
abstract mixin class _$HoldingsMarketQuoteUpdatedCopyWith<$Res> implements $HoldingsEventCopyWith<$Res> {
  factory _$HoldingsMarketQuoteUpdatedCopyWith(_HoldingsMarketQuoteUpdated value, $Res Function(_HoldingsMarketQuoteUpdated) _then) = __$HoldingsMarketQuoteUpdatedCopyWithImpl;
@useResult
$Res call({
 StockQuote quote
});


$StockQuoteCopyWith<$Res> get quote;

}
/// @nodoc
class __$HoldingsMarketQuoteUpdatedCopyWithImpl<$Res>
    implements _$HoldingsMarketQuoteUpdatedCopyWith<$Res> {
  __$HoldingsMarketQuoteUpdatedCopyWithImpl(this._self, this._then);

  final _HoldingsMarketQuoteUpdated _self;
  final $Res Function(_HoldingsMarketQuoteUpdated) _then;

/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(_HoldingsMarketQuoteUpdated(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as StockQuote,
  ));
}

/// Create a copy of HoldingsEvent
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


class HoldingsSortChanged with DiagnosticableTreeMixin implements HoldingsEvent {
  const HoldingsSortChanged(this.sortOption);
  

 final  HoldingsSortOption sortOption;

/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldingsSortChangedCopyWith<HoldingsSortChanged> get copyWith => _$HoldingsSortChangedCopyWithImpl<HoldingsSortChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsEvent.sortChanged'))
    ..add(DiagnosticsProperty('sortOption', sortOption));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldingsSortChanged&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption));
}


@override
int get hashCode => Object.hash(runtimeType,sortOption);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsEvent.sortChanged(sortOption: $sortOption)';
}


}

/// @nodoc
abstract mixin class $HoldingsSortChangedCopyWith<$Res> implements $HoldingsEventCopyWith<$Res> {
  factory $HoldingsSortChangedCopyWith(HoldingsSortChanged value, $Res Function(HoldingsSortChanged) _then) = _$HoldingsSortChangedCopyWithImpl;
@useResult
$Res call({
 HoldingsSortOption sortOption
});




}
/// @nodoc
class _$HoldingsSortChangedCopyWithImpl<$Res>
    implements $HoldingsSortChangedCopyWith<$Res> {
  _$HoldingsSortChangedCopyWithImpl(this._self, this._then);

  final HoldingsSortChanged _self;
  final $Res Function(HoldingsSortChanged) _then;

/// Create a copy of HoldingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortOption = null,}) {
  return _then(HoldingsSortChanged(
null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as HoldingsSortOption,
  ));
}


}

/// @nodoc
mixin _$HoldingsState implements DiagnosticableTreeMixin {

 bool get isLoading; Map<String, HoldingEntity> get holdingsBySymbol; List<String> get orderedSymbols; PortfolioSummary get summary; HoldingsSortOption get sortOption;
/// Create a copy of HoldingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldingsStateCopyWith<HoldingsState> get copyWith => _$HoldingsStateCopyWithImpl<HoldingsState>(this as HoldingsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('holdingsBySymbol', holdingsBySymbol))..add(DiagnosticsProperty('orderedSymbols', orderedSymbols))..add(DiagnosticsProperty('summary', summary))..add(DiagnosticsProperty('sortOption', sortOption));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldingsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.holdingsBySymbol, holdingsBySymbol)&&const DeepCollectionEquality().equals(other.orderedSymbols, orderedSymbols)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(holdingsBySymbol),const DeepCollectionEquality().hash(orderedSymbols),summary,sortOption);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsState(isLoading: $isLoading, holdingsBySymbol: $holdingsBySymbol, orderedSymbols: $orderedSymbols, summary: $summary, sortOption: $sortOption)';
}


}

/// @nodoc
abstract mixin class $HoldingsStateCopyWith<$Res>  {
  factory $HoldingsStateCopyWith(HoldingsState value, $Res Function(HoldingsState) _then) = _$HoldingsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, Map<String, HoldingEntity> holdingsBySymbol, List<String> orderedSymbols, PortfolioSummary summary, HoldingsSortOption sortOption
});




}
/// @nodoc
class _$HoldingsStateCopyWithImpl<$Res>
    implements $HoldingsStateCopyWith<$Res> {
  _$HoldingsStateCopyWithImpl(this._self, this._then);

  final HoldingsState _self;
  final $Res Function(HoldingsState) _then;

/// Create a copy of HoldingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? holdingsBySymbol = null,Object? orderedSymbols = null,Object? summary = null,Object? sortOption = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,holdingsBySymbol: null == holdingsBySymbol ? _self.holdingsBySymbol : holdingsBySymbol // ignore: cast_nullable_to_non_nullable
as Map<String, HoldingEntity>,orderedSymbols: null == orderedSymbols ? _self.orderedSymbols : orderedSymbols // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PortfolioSummary,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as HoldingsSortOption,
  ));
}

}


/// Adds pattern-matching-related methods to [HoldingsState].
extension HoldingsStatePatterns on HoldingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HoldingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HoldingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HoldingsState value)  $default,){
final _that = this;
switch (_that) {
case _HoldingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HoldingsState value)?  $default,){
final _that = this;
switch (_that) {
case _HoldingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  Map<String, HoldingEntity> holdingsBySymbol,  List<String> orderedSymbols,  PortfolioSummary summary,  HoldingsSortOption sortOption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HoldingsState() when $default != null:
return $default(_that.isLoading,_that.holdingsBySymbol,_that.orderedSymbols,_that.summary,_that.sortOption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  Map<String, HoldingEntity> holdingsBySymbol,  List<String> orderedSymbols,  PortfolioSummary summary,  HoldingsSortOption sortOption)  $default,) {final _that = this;
switch (_that) {
case _HoldingsState():
return $default(_that.isLoading,_that.holdingsBySymbol,_that.orderedSymbols,_that.summary,_that.sortOption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  Map<String, HoldingEntity> holdingsBySymbol,  List<String> orderedSymbols,  PortfolioSummary summary,  HoldingsSortOption sortOption)?  $default,) {final _that = this;
switch (_that) {
case _HoldingsState() when $default != null:
return $default(_that.isLoading,_that.holdingsBySymbol,_that.orderedSymbols,_that.summary,_that.sortOption);case _:
  return null;

}
}

}

/// @nodoc


class _HoldingsState extends HoldingsState with DiagnosticableTreeMixin {
  const _HoldingsState({this.isLoading = true, final  Map<String, HoldingEntity> holdingsBySymbol = const <String, HoldingEntity>{}, final  List<String> orderedSymbols = const <String>[], this.summary = PortfolioSummary.empty, this.sortOption = HoldingsSortOption.pnlDesc}): _holdingsBySymbol = holdingsBySymbol,_orderedSymbols = orderedSymbols,super._();
  

@override@JsonKey() final  bool isLoading;
 final  Map<String, HoldingEntity> _holdingsBySymbol;
@override@JsonKey() Map<String, HoldingEntity> get holdingsBySymbol {
  if (_holdingsBySymbol is EqualUnmodifiableMapView) return _holdingsBySymbol;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_holdingsBySymbol);
}

 final  List<String> _orderedSymbols;
@override@JsonKey() List<String> get orderedSymbols {
  if (_orderedSymbols is EqualUnmodifiableListView) return _orderedSymbols;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderedSymbols);
}

@override@JsonKey() final  PortfolioSummary summary;
@override@JsonKey() final  HoldingsSortOption sortOption;

/// Create a copy of HoldingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldingsStateCopyWith<_HoldingsState> get copyWith => __$HoldingsStateCopyWithImpl<_HoldingsState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HoldingsState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('holdingsBySymbol', holdingsBySymbol))..add(DiagnosticsProperty('orderedSymbols', orderedSymbols))..add(DiagnosticsProperty('summary', summary))..add(DiagnosticsProperty('sortOption', sortOption));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HoldingsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._holdingsBySymbol, _holdingsBySymbol)&&const DeepCollectionEquality().equals(other._orderedSymbols, _orderedSymbols)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_holdingsBySymbol),const DeepCollectionEquality().hash(_orderedSymbols),summary,sortOption);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HoldingsState(isLoading: $isLoading, holdingsBySymbol: $holdingsBySymbol, orderedSymbols: $orderedSymbols, summary: $summary, sortOption: $sortOption)';
}


}

/// @nodoc
abstract mixin class _$HoldingsStateCopyWith<$Res> implements $HoldingsStateCopyWith<$Res> {
  factory _$HoldingsStateCopyWith(_HoldingsState value, $Res Function(_HoldingsState) _then) = __$HoldingsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, Map<String, HoldingEntity> holdingsBySymbol, List<String> orderedSymbols, PortfolioSummary summary, HoldingsSortOption sortOption
});




}
/// @nodoc
class __$HoldingsStateCopyWithImpl<$Res>
    implements _$HoldingsStateCopyWith<$Res> {
  __$HoldingsStateCopyWithImpl(this._self, this._then);

  final _HoldingsState _self;
  final $Res Function(_HoldingsState) _then;

/// Create a copy of HoldingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? holdingsBySymbol = null,Object? orderedSymbols = null,Object? summary = null,Object? sortOption = null,}) {
  return _then(_HoldingsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,holdingsBySymbol: null == holdingsBySymbol ? _self._holdingsBySymbol : holdingsBySymbol // ignore: cast_nullable_to_non_nullable
as Map<String, HoldingEntity>,orderedSymbols: null == orderedSymbols ? _self._orderedSymbols : orderedSymbols // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PortfolioSummary,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as HoldingsSortOption,
  ));
}


}

// dart format on
