part of 'holdings_bloc.dart';

@freezed
sealed class HoldingsEvent with _$HoldingsEvent {
  const factory HoldingsEvent.started() = HoldingsStarted;
  const factory HoldingsEvent.holdingsUpdated(
    List<HoldingEntity> holdings,
  ) = _HoldingsUpdated;
  const factory HoldingsEvent.marketQuoteUpdated(StockQuote quote) =
      _HoldingsMarketQuoteUpdated;
  const factory HoldingsEvent.sortChanged(HoldingsSortOption sortOption) =
      HoldingsSortChanged;
}
