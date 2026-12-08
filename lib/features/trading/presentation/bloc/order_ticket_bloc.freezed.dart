// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_ticket_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderTicketEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderTicketEvent()';
}


}

/// @nodoc
class $OrderTicketEventCopyWith<$Res>  {
$OrderTicketEventCopyWith(OrderTicketEvent _, $Res Function(OrderTicketEvent) __);
}


/// Adds pattern-matching-related methods to [OrderTicketEvent].
extension OrderTicketEventPatterns on OrderTicketEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderTicketStarted value)?  started,TResult Function( OrderTicketSymbolChanged value)?  symbolChanged,TResult Function( OrderTicketSideChanged value)?  sideChanged,TResult Function( OrderTicketQuantityChanged value)?  quantityChanged,TResult Function( OrderTicketQuantityIncremented value)?  quantityIncremented,TResult Function( OrderTicketQuantityDecremented value)?  quantityDecremented,TResult Function( _OrderTicketQuoteUpdated value)?  quoteUpdated,TResult Function( _OrderTicketWalletUpdated value)?  walletUpdated,TResult Function( _OrderTicketHoldingsUpdated value)?  holdingsUpdated,TResult Function( OrderTicketSubmitted value)?  submitted,TResult Function( OrderTicketConfirmationConsumed value)?  confirmationConsumed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderTicketStarted() when started != null:
return started(_that);case OrderTicketSymbolChanged() when symbolChanged != null:
return symbolChanged(_that);case OrderTicketSideChanged() when sideChanged != null:
return sideChanged(_that);case OrderTicketQuantityChanged() when quantityChanged != null:
return quantityChanged(_that);case OrderTicketQuantityIncremented() when quantityIncremented != null:
return quantityIncremented(_that);case OrderTicketQuantityDecremented() when quantityDecremented != null:
return quantityDecremented(_that);case _OrderTicketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that);case _OrderTicketWalletUpdated() when walletUpdated != null:
return walletUpdated(_that);case _OrderTicketHoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that);case OrderTicketSubmitted() when submitted != null:
return submitted(_that);case OrderTicketConfirmationConsumed() when confirmationConsumed != null:
return confirmationConsumed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderTicketStarted value)  started,required TResult Function( OrderTicketSymbolChanged value)  symbolChanged,required TResult Function( OrderTicketSideChanged value)  sideChanged,required TResult Function( OrderTicketQuantityChanged value)  quantityChanged,required TResult Function( OrderTicketQuantityIncremented value)  quantityIncremented,required TResult Function( OrderTicketQuantityDecremented value)  quantityDecremented,required TResult Function( _OrderTicketQuoteUpdated value)  quoteUpdated,required TResult Function( _OrderTicketWalletUpdated value)  walletUpdated,required TResult Function( _OrderTicketHoldingsUpdated value)  holdingsUpdated,required TResult Function( OrderTicketSubmitted value)  submitted,required TResult Function( OrderTicketConfirmationConsumed value)  confirmationConsumed,}){
final _that = this;
switch (_that) {
case OrderTicketStarted():
return started(_that);case OrderTicketSymbolChanged():
return symbolChanged(_that);case OrderTicketSideChanged():
return sideChanged(_that);case OrderTicketQuantityChanged():
return quantityChanged(_that);case OrderTicketQuantityIncremented():
return quantityIncremented(_that);case OrderTicketQuantityDecremented():
return quantityDecremented(_that);case _OrderTicketQuoteUpdated():
return quoteUpdated(_that);case _OrderTicketWalletUpdated():
return walletUpdated(_that);case _OrderTicketHoldingsUpdated():
return holdingsUpdated(_that);case OrderTicketSubmitted():
return submitted(_that);case OrderTicketConfirmationConsumed():
return confirmationConsumed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderTicketStarted value)?  started,TResult? Function( OrderTicketSymbolChanged value)?  symbolChanged,TResult? Function( OrderTicketSideChanged value)?  sideChanged,TResult? Function( OrderTicketQuantityChanged value)?  quantityChanged,TResult? Function( OrderTicketQuantityIncremented value)?  quantityIncremented,TResult? Function( OrderTicketQuantityDecremented value)?  quantityDecremented,TResult? Function( _OrderTicketQuoteUpdated value)?  quoteUpdated,TResult? Function( _OrderTicketWalletUpdated value)?  walletUpdated,TResult? Function( _OrderTicketHoldingsUpdated value)?  holdingsUpdated,TResult? Function( OrderTicketSubmitted value)?  submitted,TResult? Function( OrderTicketConfirmationConsumed value)?  confirmationConsumed,}){
final _that = this;
switch (_that) {
case OrderTicketStarted() when started != null:
return started(_that);case OrderTicketSymbolChanged() when symbolChanged != null:
return symbolChanged(_that);case OrderTicketSideChanged() when sideChanged != null:
return sideChanged(_that);case OrderTicketQuantityChanged() when quantityChanged != null:
return quantityChanged(_that);case OrderTicketQuantityIncremented() when quantityIncremented != null:
return quantityIncremented(_that);case OrderTicketQuantityDecremented() when quantityDecremented != null:
return quantityDecremented(_that);case _OrderTicketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that);case _OrderTicketWalletUpdated() when walletUpdated != null:
return walletUpdated(_that);case _OrderTicketHoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that);case OrderTicketSubmitted() when submitted != null:
return submitted(_that);case OrderTicketConfirmationConsumed() when confirmationConsumed != null:
return confirmationConsumed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String symbol,  OrderSide side)?  started,TResult Function( String symbol)?  symbolChanged,TResult Function( OrderSide side)?  sideChanged,TResult Function( String input)?  quantityChanged,TResult Function()?  quantityIncremented,TResult Function()?  quantityDecremented,TResult Function( StockQuote quote)?  quoteUpdated,TResult Function( int balancePaise)?  walletUpdated,TResult Function( List<HoldingEntity> holdings)?  holdingsUpdated,TResult Function()?  submitted,TResult Function()?  confirmationConsumed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderTicketStarted() when started != null:
return started(_that.symbol,_that.side);case OrderTicketSymbolChanged() when symbolChanged != null:
return symbolChanged(_that.symbol);case OrderTicketSideChanged() when sideChanged != null:
return sideChanged(_that.side);case OrderTicketQuantityChanged() when quantityChanged != null:
return quantityChanged(_that.input);case OrderTicketQuantityIncremented() when quantityIncremented != null:
return quantityIncremented();case OrderTicketQuantityDecremented() when quantityDecremented != null:
return quantityDecremented();case _OrderTicketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that.quote);case _OrderTicketWalletUpdated() when walletUpdated != null:
return walletUpdated(_that.balancePaise);case _OrderTicketHoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that.holdings);case OrderTicketSubmitted() when submitted != null:
return submitted();case OrderTicketConfirmationConsumed() when confirmationConsumed != null:
return confirmationConsumed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String symbol,  OrderSide side)  started,required TResult Function( String symbol)  symbolChanged,required TResult Function( OrderSide side)  sideChanged,required TResult Function( String input)  quantityChanged,required TResult Function()  quantityIncremented,required TResult Function()  quantityDecremented,required TResult Function( StockQuote quote)  quoteUpdated,required TResult Function( int balancePaise)  walletUpdated,required TResult Function( List<HoldingEntity> holdings)  holdingsUpdated,required TResult Function()  submitted,required TResult Function()  confirmationConsumed,}) {final _that = this;
switch (_that) {
case OrderTicketStarted():
return started(_that.symbol,_that.side);case OrderTicketSymbolChanged():
return symbolChanged(_that.symbol);case OrderTicketSideChanged():
return sideChanged(_that.side);case OrderTicketQuantityChanged():
return quantityChanged(_that.input);case OrderTicketQuantityIncremented():
return quantityIncremented();case OrderTicketQuantityDecremented():
return quantityDecremented();case _OrderTicketQuoteUpdated():
return quoteUpdated(_that.quote);case _OrderTicketWalletUpdated():
return walletUpdated(_that.balancePaise);case _OrderTicketHoldingsUpdated():
return holdingsUpdated(_that.holdings);case OrderTicketSubmitted():
return submitted();case OrderTicketConfirmationConsumed():
return confirmationConsumed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String symbol,  OrderSide side)?  started,TResult? Function( String symbol)?  symbolChanged,TResult? Function( OrderSide side)?  sideChanged,TResult? Function( String input)?  quantityChanged,TResult? Function()?  quantityIncremented,TResult? Function()?  quantityDecremented,TResult? Function( StockQuote quote)?  quoteUpdated,TResult? Function( int balancePaise)?  walletUpdated,TResult? Function( List<HoldingEntity> holdings)?  holdingsUpdated,TResult? Function()?  submitted,TResult? Function()?  confirmationConsumed,}) {final _that = this;
switch (_that) {
case OrderTicketStarted() when started != null:
return started(_that.symbol,_that.side);case OrderTicketSymbolChanged() when symbolChanged != null:
return symbolChanged(_that.symbol);case OrderTicketSideChanged() when sideChanged != null:
return sideChanged(_that.side);case OrderTicketQuantityChanged() when quantityChanged != null:
return quantityChanged(_that.input);case OrderTicketQuantityIncremented() when quantityIncremented != null:
return quantityIncremented();case OrderTicketQuantityDecremented() when quantityDecremented != null:
return quantityDecremented();case _OrderTicketQuoteUpdated() when quoteUpdated != null:
return quoteUpdated(_that.quote);case _OrderTicketWalletUpdated() when walletUpdated != null:
return walletUpdated(_that.balancePaise);case _OrderTicketHoldingsUpdated() when holdingsUpdated != null:
return holdingsUpdated(_that.holdings);case OrderTicketSubmitted() when submitted != null:
return submitted();case OrderTicketConfirmationConsumed() when confirmationConsumed != null:
return confirmationConsumed();case _:
  return null;

}
}

}

/// @nodoc


class OrderTicketStarted implements OrderTicketEvent {
  const OrderTicketStarted({required this.symbol, this.side = OrderSide.buy});
  

 final  String symbol;
@JsonKey() final  OrderSide side;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTicketStartedCopyWith<OrderTicketStarted> get copyWith => _$OrderTicketStartedCopyWithImpl<OrderTicketStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketStarted&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.side, side) || other.side == side));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,side);

@override
String toString() {
  return 'OrderTicketEvent.started(symbol: $symbol, side: $side)';
}


}

/// @nodoc
abstract mixin class $OrderTicketStartedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory $OrderTicketStartedCopyWith(OrderTicketStarted value, $Res Function(OrderTicketStarted) _then) = _$OrderTicketStartedCopyWithImpl;
@useResult
$Res call({
 String symbol, OrderSide side
});




}
/// @nodoc
class _$OrderTicketStartedCopyWithImpl<$Res>
    implements $OrderTicketStartedCopyWith<$Res> {
  _$OrderTicketStartedCopyWithImpl(this._self, this._then);

  final OrderTicketStarted _self;
  final $Res Function(OrderTicketStarted) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? side = null,}) {
  return _then(OrderTicketStarted(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,
  ));
}


}

/// @nodoc


class OrderTicketSymbolChanged implements OrderTicketEvent {
  const OrderTicketSymbolChanged(this.symbol);
  

 final  String symbol;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTicketSymbolChangedCopyWith<OrderTicketSymbolChanged> get copyWith => _$OrderTicketSymbolChangedCopyWithImpl<OrderTicketSymbolChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketSymbolChanged&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode => Object.hash(runtimeType,symbol);

@override
String toString() {
  return 'OrderTicketEvent.symbolChanged(symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $OrderTicketSymbolChangedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory $OrderTicketSymbolChangedCopyWith(OrderTicketSymbolChanged value, $Res Function(OrderTicketSymbolChanged) _then) = _$OrderTicketSymbolChangedCopyWithImpl;
@useResult
$Res call({
 String symbol
});




}
/// @nodoc
class _$OrderTicketSymbolChangedCopyWithImpl<$Res>
    implements $OrderTicketSymbolChangedCopyWith<$Res> {
  _$OrderTicketSymbolChangedCopyWithImpl(this._self, this._then);

  final OrderTicketSymbolChanged _self;
  final $Res Function(OrderTicketSymbolChanged) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? symbol = null,}) {
  return _then(OrderTicketSymbolChanged(
null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OrderTicketSideChanged implements OrderTicketEvent {
  const OrderTicketSideChanged(this.side);
  

 final  OrderSide side;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTicketSideChangedCopyWith<OrderTicketSideChanged> get copyWith => _$OrderTicketSideChangedCopyWithImpl<OrderTicketSideChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketSideChanged&&(identical(other.side, side) || other.side == side));
}


@override
int get hashCode => Object.hash(runtimeType,side);

@override
String toString() {
  return 'OrderTicketEvent.sideChanged(side: $side)';
}


}

/// @nodoc
abstract mixin class $OrderTicketSideChangedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory $OrderTicketSideChangedCopyWith(OrderTicketSideChanged value, $Res Function(OrderTicketSideChanged) _then) = _$OrderTicketSideChangedCopyWithImpl;
@useResult
$Res call({
 OrderSide side
});




}
/// @nodoc
class _$OrderTicketSideChangedCopyWithImpl<$Res>
    implements $OrderTicketSideChangedCopyWith<$Res> {
  _$OrderTicketSideChangedCopyWithImpl(this._self, this._then);

  final OrderTicketSideChanged _self;
  final $Res Function(OrderTicketSideChanged) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? side = null,}) {
  return _then(OrderTicketSideChanged(
null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,
  ));
}


}

/// @nodoc


class OrderTicketQuantityChanged implements OrderTicketEvent {
  const OrderTicketQuantityChanged(this.input);
  

 final  String input;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTicketQuantityChangedCopyWith<OrderTicketQuantityChanged> get copyWith => _$OrderTicketQuantityChangedCopyWithImpl<OrderTicketQuantityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketQuantityChanged&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode => Object.hash(runtimeType,input);

@override
String toString() {
  return 'OrderTicketEvent.quantityChanged(input: $input)';
}


}

/// @nodoc
abstract mixin class $OrderTicketQuantityChangedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory $OrderTicketQuantityChangedCopyWith(OrderTicketQuantityChanged value, $Res Function(OrderTicketQuantityChanged) _then) = _$OrderTicketQuantityChangedCopyWithImpl;
@useResult
$Res call({
 String input
});




}
/// @nodoc
class _$OrderTicketQuantityChangedCopyWithImpl<$Res>
    implements $OrderTicketQuantityChangedCopyWith<$Res> {
  _$OrderTicketQuantityChangedCopyWithImpl(this._self, this._then);

  final OrderTicketQuantityChanged _self;
  final $Res Function(OrderTicketQuantityChanged) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(OrderTicketQuantityChanged(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OrderTicketQuantityIncremented implements OrderTicketEvent {
  const OrderTicketQuantityIncremented();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketQuantityIncremented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderTicketEvent.quantityIncremented()';
}


}




/// @nodoc


class OrderTicketQuantityDecremented implements OrderTicketEvent {
  const OrderTicketQuantityDecremented();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketQuantityDecremented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderTicketEvent.quantityDecremented()';
}


}




/// @nodoc


class _OrderTicketQuoteUpdated implements OrderTicketEvent {
  const _OrderTicketQuoteUpdated(this.quote);
  

 final  StockQuote quote;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTicketQuoteUpdatedCopyWith<_OrderTicketQuoteUpdated> get copyWith => __$OrderTicketQuoteUpdatedCopyWithImpl<_OrderTicketQuoteUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTicketQuoteUpdated&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode => Object.hash(runtimeType,quote);

@override
String toString() {
  return 'OrderTicketEvent.quoteUpdated(quote: $quote)';
}


}

/// @nodoc
abstract mixin class _$OrderTicketQuoteUpdatedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory _$OrderTicketQuoteUpdatedCopyWith(_OrderTicketQuoteUpdated value, $Res Function(_OrderTicketQuoteUpdated) _then) = __$OrderTicketQuoteUpdatedCopyWithImpl;
@useResult
$Res call({
 StockQuote quote
});


$StockQuoteCopyWith<$Res> get quote;

}
/// @nodoc
class __$OrderTicketQuoteUpdatedCopyWithImpl<$Res>
    implements _$OrderTicketQuoteUpdatedCopyWith<$Res> {
  __$OrderTicketQuoteUpdatedCopyWithImpl(this._self, this._then);

  final _OrderTicketQuoteUpdated _self;
  final $Res Function(_OrderTicketQuoteUpdated) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(_OrderTicketQuoteUpdated(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as StockQuote,
  ));
}

/// Create a copy of OrderTicketEvent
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


class _OrderTicketWalletUpdated implements OrderTicketEvent {
  const _OrderTicketWalletUpdated(this.balancePaise);
  

 final  int balancePaise;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTicketWalletUpdatedCopyWith<_OrderTicketWalletUpdated> get copyWith => __$OrderTicketWalletUpdatedCopyWithImpl<_OrderTicketWalletUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTicketWalletUpdated&&(identical(other.balancePaise, balancePaise) || other.balancePaise == balancePaise));
}


@override
int get hashCode => Object.hash(runtimeType,balancePaise);

@override
String toString() {
  return 'OrderTicketEvent.walletUpdated(balancePaise: $balancePaise)';
}


}

/// @nodoc
abstract mixin class _$OrderTicketWalletUpdatedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory _$OrderTicketWalletUpdatedCopyWith(_OrderTicketWalletUpdated value, $Res Function(_OrderTicketWalletUpdated) _then) = __$OrderTicketWalletUpdatedCopyWithImpl;
@useResult
$Res call({
 int balancePaise
});




}
/// @nodoc
class __$OrderTicketWalletUpdatedCopyWithImpl<$Res>
    implements _$OrderTicketWalletUpdatedCopyWith<$Res> {
  __$OrderTicketWalletUpdatedCopyWithImpl(this._self, this._then);

  final _OrderTicketWalletUpdated _self;
  final $Res Function(_OrderTicketWalletUpdated) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? balancePaise = null,}) {
  return _then(_OrderTicketWalletUpdated(
null == balancePaise ? _self.balancePaise : balancePaise // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OrderTicketHoldingsUpdated implements OrderTicketEvent {
  const _OrderTicketHoldingsUpdated(final  List<HoldingEntity> holdings): _holdings = holdings;
  

 final  List<HoldingEntity> _holdings;
 List<HoldingEntity> get holdings {
  if (_holdings is EqualUnmodifiableListView) return _holdings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holdings);
}


/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTicketHoldingsUpdatedCopyWith<_OrderTicketHoldingsUpdated> get copyWith => __$OrderTicketHoldingsUpdatedCopyWithImpl<_OrderTicketHoldingsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTicketHoldingsUpdated&&const DeepCollectionEquality().equals(other._holdings, _holdings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_holdings));

@override
String toString() {
  return 'OrderTicketEvent.holdingsUpdated(holdings: $holdings)';
}


}

/// @nodoc
abstract mixin class _$OrderTicketHoldingsUpdatedCopyWith<$Res> implements $OrderTicketEventCopyWith<$Res> {
  factory _$OrderTicketHoldingsUpdatedCopyWith(_OrderTicketHoldingsUpdated value, $Res Function(_OrderTicketHoldingsUpdated) _then) = __$OrderTicketHoldingsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<HoldingEntity> holdings
});




}
/// @nodoc
class __$OrderTicketHoldingsUpdatedCopyWithImpl<$Res>
    implements _$OrderTicketHoldingsUpdatedCopyWith<$Res> {
  __$OrderTicketHoldingsUpdatedCopyWithImpl(this._self, this._then);

  final _OrderTicketHoldingsUpdated _self;
  final $Res Function(_OrderTicketHoldingsUpdated) _then;

/// Create a copy of OrderTicketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? holdings = null,}) {
  return _then(_OrderTicketHoldingsUpdated(
null == holdings ? _self._holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<HoldingEntity>,
  ));
}


}

/// @nodoc


class OrderTicketSubmitted implements OrderTicketEvent {
  const OrderTicketSubmitted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderTicketEvent.submitted()';
}


}




/// @nodoc


class OrderTicketConfirmationConsumed implements OrderTicketEvent {
  const OrderTicketConfirmationConsumed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketConfirmationConsumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderTicketEvent.confirmationConsumed()';
}


}




/// @nodoc
mixin _$OrderTicketState {

 StockQuote get quote; OrderSide get side; String get quantityInput; int? get parsedQuantity; int get walletBalancePaise; int get availableHoldingsQuantity; String? get validationError; String? get submissionError; bool get isSubmitting; TradeConfirmation? get confirmation;
/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTicketStateCopyWith<OrderTicketState> get copyWith => _$OrderTicketStateCopyWithImpl<OrderTicketState>(this as OrderTicketState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTicketState&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.side, side) || other.side == side)&&(identical(other.quantityInput, quantityInput) || other.quantityInput == quantityInput)&&(identical(other.parsedQuantity, parsedQuantity) || other.parsedQuantity == parsedQuantity)&&(identical(other.walletBalancePaise, walletBalancePaise) || other.walletBalancePaise == walletBalancePaise)&&(identical(other.availableHoldingsQuantity, availableHoldingsQuantity) || other.availableHoldingsQuantity == availableHoldingsQuantity)&&(identical(other.validationError, validationError) || other.validationError == validationError)&&(identical(other.submissionError, submissionError) || other.submissionError == submissionError)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation));
}


@override
int get hashCode => Object.hash(runtimeType,quote,side,quantityInput,parsedQuantity,walletBalancePaise,availableHoldingsQuantity,validationError,submissionError,isSubmitting,confirmation);

@override
String toString() {
  return 'OrderTicketState(quote: $quote, side: $side, quantityInput: $quantityInput, parsedQuantity: $parsedQuantity, walletBalancePaise: $walletBalancePaise, availableHoldingsQuantity: $availableHoldingsQuantity, validationError: $validationError, submissionError: $submissionError, isSubmitting: $isSubmitting, confirmation: $confirmation)';
}


}

/// @nodoc
abstract mixin class $OrderTicketStateCopyWith<$Res>  {
  factory $OrderTicketStateCopyWith(OrderTicketState value, $Res Function(OrderTicketState) _then) = _$OrderTicketStateCopyWithImpl;
@useResult
$Res call({
 StockQuote quote, OrderSide side, String quantityInput, int? parsedQuantity, int walletBalancePaise, int availableHoldingsQuantity, String? validationError, String? submissionError, bool isSubmitting, TradeConfirmation? confirmation
});


$StockQuoteCopyWith<$Res> get quote;$TradeConfirmationCopyWith<$Res>? get confirmation;

}
/// @nodoc
class _$OrderTicketStateCopyWithImpl<$Res>
    implements $OrderTicketStateCopyWith<$Res> {
  _$OrderTicketStateCopyWithImpl(this._self, this._then);

  final OrderTicketState _self;
  final $Res Function(OrderTicketState) _then;

/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quote = null,Object? side = null,Object? quantityInput = null,Object? parsedQuantity = freezed,Object? walletBalancePaise = null,Object? availableHoldingsQuantity = null,Object? validationError = freezed,Object? submissionError = freezed,Object? isSubmitting = null,Object? confirmation = freezed,}) {
  return _then(_self.copyWith(
quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as StockQuote,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,quantityInput: null == quantityInput ? _self.quantityInput : quantityInput // ignore: cast_nullable_to_non_nullable
as String,parsedQuantity: freezed == parsedQuantity ? _self.parsedQuantity : parsedQuantity // ignore: cast_nullable_to_non_nullable
as int?,walletBalancePaise: null == walletBalancePaise ? _self.walletBalancePaise : walletBalancePaise // ignore: cast_nullable_to_non_nullable
as int,availableHoldingsQuantity: null == availableHoldingsQuantity ? _self.availableHoldingsQuantity : availableHoldingsQuantity // ignore: cast_nullable_to_non_nullable
as int,validationError: freezed == validationError ? _self.validationError : validationError // ignore: cast_nullable_to_non_nullable
as String?,submissionError: freezed == submissionError ? _self.submissionError : submissionError // ignore: cast_nullable_to_non_nullable
as String?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,confirmation: freezed == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as TradeConfirmation?,
  ));
}
/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockQuoteCopyWith<$Res> get quote {
  
  return $StockQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TradeConfirmationCopyWith<$Res>? get confirmation {
    if (_self.confirmation == null) {
    return null;
  }

  return $TradeConfirmationCopyWith<$Res>(_self.confirmation!, (value) {
    return _then(_self.copyWith(confirmation: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderTicketState].
extension OrderTicketStatePatterns on OrderTicketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTicketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTicketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTicketState value)  $default,){
final _that = this;
switch (_that) {
case _OrderTicketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTicketState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTicketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StockQuote quote,  OrderSide side,  String quantityInput,  int? parsedQuantity,  int walletBalancePaise,  int availableHoldingsQuantity,  String? validationError,  String? submissionError,  bool isSubmitting,  TradeConfirmation? confirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderTicketState() when $default != null:
return $default(_that.quote,_that.side,_that.quantityInput,_that.parsedQuantity,_that.walletBalancePaise,_that.availableHoldingsQuantity,_that.validationError,_that.submissionError,_that.isSubmitting,_that.confirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StockQuote quote,  OrderSide side,  String quantityInput,  int? parsedQuantity,  int walletBalancePaise,  int availableHoldingsQuantity,  String? validationError,  String? submissionError,  bool isSubmitting,  TradeConfirmation? confirmation)  $default,) {final _that = this;
switch (_that) {
case _OrderTicketState():
return $default(_that.quote,_that.side,_that.quantityInput,_that.parsedQuantity,_that.walletBalancePaise,_that.availableHoldingsQuantity,_that.validationError,_that.submissionError,_that.isSubmitting,_that.confirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StockQuote quote,  OrderSide side,  String quantityInput,  int? parsedQuantity,  int walletBalancePaise,  int availableHoldingsQuantity,  String? validationError,  String? submissionError,  bool isSubmitting,  TradeConfirmation? confirmation)?  $default,) {final _that = this;
switch (_that) {
case _OrderTicketState() when $default != null:
return $default(_that.quote,_that.side,_that.quantityInput,_that.parsedQuantity,_that.walletBalancePaise,_that.availableHoldingsQuantity,_that.validationError,_that.submissionError,_that.isSubmitting,_that.confirmation);case _:
  return null;

}
}

}

/// @nodoc


class _OrderTicketState extends OrderTicketState {
  const _OrderTicketState({required this.quote, required this.side, required this.quantityInput, required this.parsedQuantity, required this.walletBalancePaise, required this.availableHoldingsQuantity, this.validationError, this.submissionError, this.isSubmitting = false, this.confirmation}): super._();
  

@override final  StockQuote quote;
@override final  OrderSide side;
@override final  String quantityInput;
@override final  int? parsedQuantity;
@override final  int walletBalancePaise;
@override final  int availableHoldingsQuantity;
@override final  String? validationError;
@override final  String? submissionError;
@override@JsonKey() final  bool isSubmitting;
@override final  TradeConfirmation? confirmation;

/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTicketStateCopyWith<_OrderTicketState> get copyWith => __$OrderTicketStateCopyWithImpl<_OrderTicketState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTicketState&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.side, side) || other.side == side)&&(identical(other.quantityInput, quantityInput) || other.quantityInput == quantityInput)&&(identical(other.parsedQuantity, parsedQuantity) || other.parsedQuantity == parsedQuantity)&&(identical(other.walletBalancePaise, walletBalancePaise) || other.walletBalancePaise == walletBalancePaise)&&(identical(other.availableHoldingsQuantity, availableHoldingsQuantity) || other.availableHoldingsQuantity == availableHoldingsQuantity)&&(identical(other.validationError, validationError) || other.validationError == validationError)&&(identical(other.submissionError, submissionError) || other.submissionError == submissionError)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation));
}


@override
int get hashCode => Object.hash(runtimeType,quote,side,quantityInput,parsedQuantity,walletBalancePaise,availableHoldingsQuantity,validationError,submissionError,isSubmitting,confirmation);

@override
String toString() {
  return 'OrderTicketState(quote: $quote, side: $side, quantityInput: $quantityInput, parsedQuantity: $parsedQuantity, walletBalancePaise: $walletBalancePaise, availableHoldingsQuantity: $availableHoldingsQuantity, validationError: $validationError, submissionError: $submissionError, isSubmitting: $isSubmitting, confirmation: $confirmation)';
}


}

/// @nodoc
abstract mixin class _$OrderTicketStateCopyWith<$Res> implements $OrderTicketStateCopyWith<$Res> {
  factory _$OrderTicketStateCopyWith(_OrderTicketState value, $Res Function(_OrderTicketState) _then) = __$OrderTicketStateCopyWithImpl;
@override @useResult
$Res call({
 StockQuote quote, OrderSide side, String quantityInput, int? parsedQuantity, int walletBalancePaise, int availableHoldingsQuantity, String? validationError, String? submissionError, bool isSubmitting, TradeConfirmation? confirmation
});


@override $StockQuoteCopyWith<$Res> get quote;@override $TradeConfirmationCopyWith<$Res>? get confirmation;

}
/// @nodoc
class __$OrderTicketStateCopyWithImpl<$Res>
    implements _$OrderTicketStateCopyWith<$Res> {
  __$OrderTicketStateCopyWithImpl(this._self, this._then);

  final _OrderTicketState _self;
  final $Res Function(_OrderTicketState) _then;

/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quote = null,Object? side = null,Object? quantityInput = null,Object? parsedQuantity = freezed,Object? walletBalancePaise = null,Object? availableHoldingsQuantity = null,Object? validationError = freezed,Object? submissionError = freezed,Object? isSubmitting = null,Object? confirmation = freezed,}) {
  return _then(_OrderTicketState(
quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as StockQuote,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,quantityInput: null == quantityInput ? _self.quantityInput : quantityInput // ignore: cast_nullable_to_non_nullable
as String,parsedQuantity: freezed == parsedQuantity ? _self.parsedQuantity : parsedQuantity // ignore: cast_nullable_to_non_nullable
as int?,walletBalancePaise: null == walletBalancePaise ? _self.walletBalancePaise : walletBalancePaise // ignore: cast_nullable_to_non_nullable
as int,availableHoldingsQuantity: null == availableHoldingsQuantity ? _self.availableHoldingsQuantity : availableHoldingsQuantity // ignore: cast_nullable_to_non_nullable
as int,validationError: freezed == validationError ? _self.validationError : validationError // ignore: cast_nullable_to_non_nullable
as String?,submissionError: freezed == submissionError ? _self.submissionError : submissionError // ignore: cast_nullable_to_non_nullable
as String?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,confirmation: freezed == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as TradeConfirmation?,
  ));
}

/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockQuoteCopyWith<$Res> get quote {
  
  return $StockQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of OrderTicketState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TradeConfirmationCopyWith<$Res>? get confirmation {
    if (_self.confirmation == null) {
    return null;
  }

  return $TradeConfirmationCopyWith<$Res>(_self.confirmation!, (value) {
    return _then(_self.copyWith(confirmation: value));
  });
}
}

// dart format on
