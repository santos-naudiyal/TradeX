part of 'order_ticket_bloc.dart';

@freezed
abstract class OrderTicketState with _$OrderTicketState {
  const OrderTicketState._();

  const factory OrderTicketState({
    required StockQuote quote,
    required OrderSide side,
    required String quantityInput,
    required int? parsedQuantity,
    required int walletBalancePaise,
    required int availableHoldingsQuantity,
    String? validationError,
    String? submissionError,
    @Default(false) bool isSubmitting,
    TradeConfirmation? confirmation,
  }) = _OrderTicketState;

  int get projectedTotalPaise =>
      parsedQuantity != null && parsedQuantity! > 0
          ? parsedQuantity! * quote.ltpPaise
          : 0;

  Money get projectedTotalMoney => Money(projectedTotalPaise);

  Money get walletBalanceMoney => Money(walletBalancePaise);

  int get remainingBalanceAfterBuyPaise =>
      walletBalancePaise - projectedTotalPaise;

  Money get remainingBalanceAfterBuyMoney =>
      Money(remainingBalanceAfterBuyPaise);

  bool get canSubmit =>
      !isSubmitting &&
      validationError == null &&
      parsedQuantity != null &&
      parsedQuantity! > 0;
}
