part of 'market_bloc.dart';

@freezed
sealed class MarketEvent with _$MarketEvent {
  const factory MarketEvent.started() = MarketStarted;
  const factory MarketEvent.quoteUpdated(StockQuote quote) =
      MarketQuoteUpdated;
  const factory MarketEvent.searchChanged(String query) = MarketSearchChanged;
  const factory MarketEvent.sortChanged(MarketSortOption sortOption) =
      MarketSortChanged;
  const factory MarketEvent.frequencyChanged(MarketTickFrequency frequency) =
      MarketFrequencyChanged;
}
