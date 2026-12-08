import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/money/money.dart';

part 'order_entity.freezed.dart';

enum OrderSide {
  buy('BUY'),
  sell('SELL');

  const OrderSide(this.label);
  final String label;

  static OrderSide fromString(String value) {
    return switch (value.trim().toUpperCase()) {
      'BUY' => OrderSide.buy,
      'SELL' => OrderSide.sell,
      _ => throw ArgumentError.value(value, 'side', 'Unsupported order side'),
    };
  }
}

@freezed
abstract class OrderEntity with _$OrderEntity {
  const OrderEntity._();

  const factory OrderEntity({
    required int id,
    required String reference,
    required String symbol,
    required OrderSide side,
    required int quantity,
    required int executionPricePaise,
    required int totalValuePaise,
    required DateTime timestamp,
  }) = _OrderEntity;

  Money get executionPriceMoney => Money(executionPricePaise);
  Money get totalValueMoney => Money(totalValuePaise);
}
