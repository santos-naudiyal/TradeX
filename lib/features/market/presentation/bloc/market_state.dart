part of 'market_bloc.dart';

enum MarketSortOption {
  defaultOrder('Default'),
  symbolAsc('Symbol A–Z'),
  changeDesc('Top Gainers'),
  changeAsc('Top Losers'),
  priceDesc('Price High–Low');

  const MarketSortOption(this.label);
  final String label;
}

@freezed
abstract class MarketState with _$MarketState {
  const MarketState._();

  const factory MarketState({
    required Map<String, StockQuote> quotes,
    required List<String> visibleSymbols,
    required MarketTickFrequency frequency,
    required String searchQuery,
    required MarketSortOption sortOption,
    required int totalTicks,
  }) = _MarketState;

  int get advancersCount => quotes.values
      .where((q) => q.changePaise > 0)
      .length;

  int get declinersCount => quotes.values
      .where((q) => q.changePaise < 0)
      .length;

  int get unchangedCount => quotes.values
      .where((q) => q.changePaise == 0)
      .length;
}
