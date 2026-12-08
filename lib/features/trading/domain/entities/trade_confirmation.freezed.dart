// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trade_confirmation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TradeConfirmation {

 int get orderId; String get reference; String get symbol; String get companyName; OrderSide get side; int get quantity; int get executionPricePaise; int get totalValuePaise; DateTime get timestamp; int get updatedWalletBalancePaise;
/// Create a copy of TradeConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TradeConfirmationCopyWith<TradeConfirmation> get copyWith => _$TradeConfirmationCopyWithImpl<TradeConfirmation>(this as TradeConfirmation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TradeConfirmation&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.side, side) || other.side == side)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.executionPricePaise, executionPricePaise) || other.executionPricePaise == executionPricePaise)&&(identical(other.totalValuePaise, totalValuePaise) || other.totalValuePaise == totalValuePaise)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.updatedWalletBalancePaise, updatedWalletBalancePaise) || other.updatedWalletBalancePaise == updatedWalletBalancePaise));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,reference,symbol,companyName,side,quantity,executionPricePaise,totalValuePaise,timestamp,updatedWalletBalancePaise);

@override
String toString() {
  return 'TradeConfirmation(orderId: $orderId, reference: $reference, symbol: $symbol, companyName: $companyName, side: $side, quantity: $quantity, executionPricePaise: $executionPricePaise, totalValuePaise: $totalValuePaise, timestamp: $timestamp, updatedWalletBalancePaise: $updatedWalletBalancePaise)';
}


}

/// @nodoc
abstract mixin class $TradeConfirmationCopyWith<$Res>  {
  factory $TradeConfirmationCopyWith(TradeConfirmation value, $Res Function(TradeConfirmation) _then) = _$TradeConfirmationCopyWithImpl;
@useResult
$Res call({
 int orderId, String reference, String symbol, String companyName, OrderSide side, int quantity, int executionPricePaise, int totalValuePaise, DateTime timestamp, int updatedWalletBalancePaise
});




}
/// @nodoc
class _$TradeConfirmationCopyWithImpl<$Res>
    implements $TradeConfirmationCopyWith<$Res> {
  _$TradeConfirmationCopyWithImpl(this._self, this._then);

  final TradeConfirmation _self;
  final $Res Function(TradeConfirmation) _then;

/// Create a copy of TradeConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? reference = null,Object? symbol = null,Object? companyName = null,Object? side = null,Object? quantity = null,Object? executionPricePaise = null,Object? totalValuePaise = null,Object? timestamp = null,Object? updatedWalletBalancePaise = null,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,executionPricePaise: null == executionPricePaise ? _self.executionPricePaise : executionPricePaise // ignore: cast_nullable_to_non_nullable
as int,totalValuePaise: null == totalValuePaise ? _self.totalValuePaise : totalValuePaise // ignore: cast_nullable_to_non_nullable
as int,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,updatedWalletBalancePaise: null == updatedWalletBalancePaise ? _self.updatedWalletBalancePaise : updatedWalletBalancePaise // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TradeConfirmation].
extension TradeConfirmationPatterns on TradeConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TradeConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TradeConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TradeConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _TradeConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TradeConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _TradeConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderId,  String reference,  String symbol,  String companyName,  OrderSide side,  int quantity,  int executionPricePaise,  int totalValuePaise,  DateTime timestamp,  int updatedWalletBalancePaise)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TradeConfirmation() when $default != null:
return $default(_that.orderId,_that.reference,_that.symbol,_that.companyName,_that.side,_that.quantity,_that.executionPricePaise,_that.totalValuePaise,_that.timestamp,_that.updatedWalletBalancePaise);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderId,  String reference,  String symbol,  String companyName,  OrderSide side,  int quantity,  int executionPricePaise,  int totalValuePaise,  DateTime timestamp,  int updatedWalletBalancePaise)  $default,) {final _that = this;
switch (_that) {
case _TradeConfirmation():
return $default(_that.orderId,_that.reference,_that.symbol,_that.companyName,_that.side,_that.quantity,_that.executionPricePaise,_that.totalValuePaise,_that.timestamp,_that.updatedWalletBalancePaise);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderId,  String reference,  String symbol,  String companyName,  OrderSide side,  int quantity,  int executionPricePaise,  int totalValuePaise,  DateTime timestamp,  int updatedWalletBalancePaise)?  $default,) {final _that = this;
switch (_that) {
case _TradeConfirmation() when $default != null:
return $default(_that.orderId,_that.reference,_that.symbol,_that.companyName,_that.side,_that.quantity,_that.executionPricePaise,_that.totalValuePaise,_that.timestamp,_that.updatedWalletBalancePaise);case _:
  return null;

}
}

}

/// @nodoc


class _TradeConfirmation extends TradeConfirmation {
  const _TradeConfirmation({required this.orderId, required this.reference, required this.symbol, required this.companyName, required this.side, required this.quantity, required this.executionPricePaise, required this.totalValuePaise, required this.timestamp, required this.updatedWalletBalancePaise}): super._();
  

@override final  int orderId;
@override final  String reference;
@override final  String symbol;
@override final  String companyName;
@override final  OrderSide side;
@override final  int quantity;
@override final  int executionPricePaise;
@override final  int totalValuePaise;
@override final  DateTime timestamp;
@override final  int updatedWalletBalancePaise;

/// Create a copy of TradeConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TradeConfirmationCopyWith<_TradeConfirmation> get copyWith => __$TradeConfirmationCopyWithImpl<_TradeConfirmation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TradeConfirmation&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.side, side) || other.side == side)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.executionPricePaise, executionPricePaise) || other.executionPricePaise == executionPricePaise)&&(identical(other.totalValuePaise, totalValuePaise) || other.totalValuePaise == totalValuePaise)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.updatedWalletBalancePaise, updatedWalletBalancePaise) || other.updatedWalletBalancePaise == updatedWalletBalancePaise));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,reference,symbol,companyName,side,quantity,executionPricePaise,totalValuePaise,timestamp,updatedWalletBalancePaise);

@override
String toString() {
  return 'TradeConfirmation(orderId: $orderId, reference: $reference, symbol: $symbol, companyName: $companyName, side: $side, quantity: $quantity, executionPricePaise: $executionPricePaise, totalValuePaise: $totalValuePaise, timestamp: $timestamp, updatedWalletBalancePaise: $updatedWalletBalancePaise)';
}


}

/// @nodoc
abstract mixin class _$TradeConfirmationCopyWith<$Res> implements $TradeConfirmationCopyWith<$Res> {
  factory _$TradeConfirmationCopyWith(_TradeConfirmation value, $Res Function(_TradeConfirmation) _then) = __$TradeConfirmationCopyWithImpl;
@override @useResult
$Res call({
 int orderId, String reference, String symbol, String companyName, OrderSide side, int quantity, int executionPricePaise, int totalValuePaise, DateTime timestamp, int updatedWalletBalancePaise
});




}
/// @nodoc
class __$TradeConfirmationCopyWithImpl<$Res>
    implements _$TradeConfirmationCopyWith<$Res> {
  __$TradeConfirmationCopyWithImpl(this._self, this._then);

  final _TradeConfirmation _self;
  final $Res Function(_TradeConfirmation) _then;

/// Create a copy of TradeConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? reference = null,Object? symbol = null,Object? companyName = null,Object? side = null,Object? quantity = null,Object? executionPricePaise = null,Object? totalValuePaise = null,Object? timestamp = null,Object? updatedWalletBalancePaise = null,}) {
  return _then(_TradeConfirmation(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,executionPricePaise: null == executionPricePaise ? _self.executionPricePaise : executionPricePaise // ignore: cast_nullable_to_non_nullable
as int,totalValuePaise: null == totalValuePaise ? _self.totalValuePaise : totalValuePaise // ignore: cast_nullable_to_non_nullable
as int,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,updatedWalletBalancePaise: null == updatedWalletBalancePaise ? _self.updatedWalletBalancePaise : updatedWalletBalancePaise // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
