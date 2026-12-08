part of 'order_ticket_bloc.dart';

@freezed
sealed class OrderTicketEvent with _$OrderTicketEvent {
  const factory OrderTicketEvent.started({
    required String symbol,
    @Default(OrderSide.buy) OrderSide side,
  }) = OrderTicketStarted;
  const factory OrderTicketEvent.symbolChanged(String symbol) =
      OrderTicketSymbolChanged;
  const factory OrderTicketEvent.sideChanged(OrderSide side) =
      OrderTicketSideChanged;
  const factory OrderTicketEvent.quantityChanged(String input) =
      OrderTicketQuantityChanged;
  const factory OrderTicketEvent.quantityIncremented() =
      OrderTicketQuantityIncremented;
  const factory OrderTicketEvent.quantityDecremented() =
      OrderTicketQuantityDecremented;
  const factory OrderTicketEvent.quoteUpdated(StockQuote quote) =
      _OrderTicketQuoteUpdated;
  const factory OrderTicketEvent.walletUpdated(int balancePaise) =
      _OrderTicketWalletUpdated;
  const factory OrderTicketEvent.holdingsUpdated(
    List<HoldingEntity> holdings,
  ) = _OrderTicketHoldingsUpdated;
  const factory OrderTicketEvent.submitted() = OrderTicketSubmitted;
  const factory OrderTicketEvent.confirmationConsumed() =
      OrderTicketConfirmationConsumed;
}
