// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockQuote {

 String get symbol; String get companyName; int get openPricePaise; int get previousPricePaise; int get ltpPaise; int get changePaise; int get changeBasisPoints; PriceDirection get tickDirection; PriceDirection get dayDirection; int get sequence; DateTime get updatedAt;
/// Create a copy of StockQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockQuoteCopyWith<StockQuote> get copyWith => _$StockQuoteCopyWithImpl<StockQuote>(this as StockQuote, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockQuote&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.openPricePaise, openPricePaise) || other.openPricePaise == openPricePaise)&&(identical(other.previousPricePaise, previousPricePaise) || other.previousPricePaise == previousPricePaise)&&(identical(other.ltpPaise, ltpPaise) || other.ltpPaise == ltpPaise)&&(identical(other.changePaise, changePaise) || other.changePaise == changePaise)&&(identical(other.changeBasisPoints, changeBasisPoints) || other.changeBasisPoints == changeBasisPoints)&&(identical(other.tickDirection, tickDirection) || other.tickDirection == tickDirection)&&(identical(other.dayDirection, dayDirection) || other.dayDirection == dayDirection)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,companyName,openPricePaise,previousPricePaise,ltpPaise,changePaise,changeBasisPoints,tickDirection,dayDirection,sequence,updatedAt);

@override
String toString() {
  return 'StockQuote(symbol: $symbol, companyName: $companyName, openPricePaise: $openPricePaise, previousPricePaise: $previousPricePaise, ltpPaise: $ltpPaise, changePaise: $changePaise, changeBasisPoints: $changeBasisPoints, tickDirection: $tickDirection, dayDirection: $dayDirection, sequence: $sequence, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $StockQuoteCopyWith<$Res>  {
  factory $StockQuoteCopyWith(StockQuote value, $Res Function(StockQuote) _then) = _$StockQuoteCopyWithImpl;
@useResult
$Res call({
 String symbol, String companyName, int openPricePaise, int previousPricePaise, int ltpPaise, int changePaise, int changeBasisPoints, PriceDirection tickDirection, PriceDirection dayDirection, int sequence, DateTime updatedAt
});




}
/// @nodoc
class _$StockQuoteCopyWithImpl<$Res>
    implements $StockQuoteCopyWith<$Res> {
  _$StockQuoteCopyWithImpl(this._self, this._then);

  final StockQuote _self;
  final $Res Function(StockQuote) _then;

/// Create a copy of StockQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? symbol = null,Object? companyName = null,Object? openPricePaise = null,Object? previousPricePaise = null,Object? ltpPaise = null,Object? changePaise = null,Object? changeBasisPoints = null,Object? tickDirection = null,Object? dayDirection = null,Object? sequence = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,openPricePaise: null == openPricePaise ? _self.openPricePaise : openPricePaise // ignore: cast_nullable_to_non_nullable
as int,previousPricePaise: null == previousPricePaise ? _self.previousPricePaise : previousPricePaise // ignore: cast_nullable_to_non_nullable
as int,ltpPaise: null == ltpPaise ? _self.ltpPaise : ltpPaise // ignore: cast_nullable_to_non_nullable
as int,changePaise: null == changePaise ? _self.changePaise : changePaise // ignore: cast_nullable_to_non_nullable
as int,changeBasisPoints: null == changeBasisPoints ? _self.changeBasisPoints : changeBasisPoints // ignore: cast_nullable_to_non_nullable
as int,tickDirection: null == tickDirection ? _self.tickDirection : tickDirection // ignore: cast_nullable_to_non_nullable
as PriceDirection,dayDirection: null == dayDirection ? _self.dayDirection : dayDirection // ignore: cast_nullable_to_non_nullable
as PriceDirection,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StockQuote].
extension StockQuotePatterns on StockQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockQuote value)  $default,){
final _that = this;
switch (_that) {
case _StockQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockQuote value)?  $default,){
final _that = this;
switch (_that) {
case _StockQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String symbol,  String companyName,  int openPricePaise,  int previousPricePaise,  int ltpPaise,  int changePaise,  int changeBasisPoints,  PriceDirection tickDirection,  PriceDirection dayDirection,  int sequence,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockQuote() when $default != null:
return $default(_that.symbol,_that.companyName,_that.openPricePaise,_that.previousPricePaise,_that.ltpPaise,_that.changePaise,_that.changeBasisPoints,_that.tickDirection,_that.dayDirection,_that.sequence,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String symbol,  String companyName,  int openPricePaise,  int previousPricePaise,  int ltpPaise,  int changePaise,  int changeBasisPoints,  PriceDirection tickDirection,  PriceDirection dayDirection,  int sequence,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _StockQuote():
return $default(_that.symbol,_that.companyName,_that.openPricePaise,_that.previousPricePaise,_that.ltpPaise,_that.changePaise,_that.changeBasisPoints,_that.tickDirection,_that.dayDirection,_that.sequence,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String symbol,  String companyName,  int openPricePaise,  int previousPricePaise,  int ltpPaise,  int changePaise,  int changeBasisPoints,  PriceDirection tickDirection,  PriceDirection dayDirection,  int sequence,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _StockQuote() when $default != null:
return $default(_that.symbol,_that.companyName,_that.openPricePaise,_that.previousPricePaise,_that.ltpPaise,_that.changePaise,_that.changeBasisPoints,_that.tickDirection,_that.dayDirection,_that.sequence,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _StockQuote extends StockQuote {
  const _StockQuote({required this.symbol, required this.companyName, required this.openPricePaise, required this.previousPricePaise, required this.ltpPaise, required this.changePaise, required this.changeBasisPoints, required this.tickDirection, required this.dayDirection, required this.sequence, required this.updatedAt}): super._();
  

@override final  String symbol;
@override final  String companyName;
@override final  int openPricePaise;
@override final  int previousPricePaise;
@override final  int ltpPaise;
@override final  int changePaise;
@override final  int changeBasisPoints;
@override final  PriceDirection tickDirection;
@override final  PriceDirection dayDirection;
@override final  int sequence;
@override final  DateTime updatedAt;

/// Create a copy of StockQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockQuoteCopyWith<_StockQuote> get copyWith => __$StockQuoteCopyWithImpl<_StockQuote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockQuote&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.openPricePaise, openPricePaise) || other.openPricePaise == openPricePaise)&&(identical(other.previousPricePaise, previousPricePaise) || other.previousPricePaise == previousPricePaise)&&(identical(other.ltpPaise, ltpPaise) || other.ltpPaise == ltpPaise)&&(identical(other.changePaise, changePaise) || other.changePaise == changePaise)&&(identical(other.changeBasisPoints, changeBasisPoints) || other.changeBasisPoints == changeBasisPoints)&&(identical(other.tickDirection, tickDirection) || other.tickDirection == tickDirection)&&(identical(other.dayDirection, dayDirection) || other.dayDirection == dayDirection)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,companyName,openPricePaise,previousPricePaise,ltpPaise,changePaise,changeBasisPoints,tickDirection,dayDirection,sequence,updatedAt);

@override
String toString() {
  return 'StockQuote(symbol: $symbol, companyName: $companyName, openPricePaise: $openPricePaise, previousPricePaise: $previousPricePaise, ltpPaise: $ltpPaise, changePaise: $changePaise, changeBasisPoints: $changeBasisPoints, tickDirection: $tickDirection, dayDirection: $dayDirection, sequence: $sequence, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$StockQuoteCopyWith<$Res> implements $StockQuoteCopyWith<$Res> {
  factory _$StockQuoteCopyWith(_StockQuote value, $Res Function(_StockQuote) _then) = __$StockQuoteCopyWithImpl;
@override @useResult
$Res call({
 String symbol, String companyName, int openPricePaise, int previousPricePaise, int ltpPaise, int changePaise, int changeBasisPoints, PriceDirection tickDirection, PriceDirection dayDirection, int sequence, DateTime updatedAt
});




}
/// @nodoc
class __$StockQuoteCopyWithImpl<$Res>
    implements _$StockQuoteCopyWith<$Res> {
  __$StockQuoteCopyWithImpl(this._self, this._then);

  final _StockQuote _self;
  final $Res Function(_StockQuote) _then;

/// Create a copy of StockQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? companyName = null,Object? openPricePaise = null,Object? previousPricePaise = null,Object? ltpPaise = null,Object? changePaise = null,Object? changeBasisPoints = null,Object? tickDirection = null,Object? dayDirection = null,Object? sequence = null,Object? updatedAt = null,}) {
  return _then(_StockQuote(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,openPricePaise: null == openPricePaise ? _self.openPricePaise : openPricePaise // ignore: cast_nullable_to_non_nullable
as int,previousPricePaise: null == previousPricePaise ? _self.previousPricePaise : previousPricePaise // ignore: cast_nullable_to_non_nullable
as int,ltpPaise: null == ltpPaise ? _self.ltpPaise : ltpPaise // ignore: cast_nullable_to_non_nullable
as int,changePaise: null == changePaise ? _self.changePaise : changePaise // ignore: cast_nullable_to_non_nullable
as int,changeBasisPoints: null == changeBasisPoints ? _self.changeBasisPoints : changeBasisPoints // ignore: cast_nullable_to_non_nullable
as int,tickDirection: null == tickDirection ? _self.tickDirection : tickDirection // ignore: cast_nullable_to_non_nullable
as PriceDirection,dayDirection: null == dayDirection ? _self.dayDirection : dayDirection // ignore: cast_nullable_to_non_nullable
as PriceDirection,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
