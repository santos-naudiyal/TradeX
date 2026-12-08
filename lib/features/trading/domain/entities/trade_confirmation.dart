import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';

part 'trade_confirmation.freezed.dart';

/// Immutable confirmation payload emitted strictly after SQLite persistence commits.
@freezed
abstract class TradeConfirmation with _$TradeConfirmation {
  const TradeConfirmation._();

  const factory TradeConfirmation({
    required int orderId,
    required String reference,
    required String symbol,
    required String companyName,
    required OrderSide side,
    required int quantity,
    required int executionPricePaise,
    required int totalValuePaise,
    required DateTime timestamp,
    required int updatedWalletBalancePaise,
  }) = _TradeConfirmation;

  Money get executionPriceMoney => Money(executionPricePaise);
  Money get totalValueMoney => Money(totalValuePaise);
  Money get updatedWalletBalanceMoney => Money(updatedWalletBalancePaise);
}
