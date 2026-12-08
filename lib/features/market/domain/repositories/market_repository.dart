import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';

/// Centralized market data boundary consumed by all features.
abstract interface class MarketRepository {
  /// Immutable snapshot of all 10 supported stocks keyed by symbol.
  Map<String, StockQuote> get currentQuotes;

  /// Latest quote for [symbol].
  StockQuote getQuote(String symbol);

  /// Broadcast stream of individual quote updates.
  Stream<StockQuote> get quoteUpdates;

  /// Current tick frequency setting.
  MarketTickFrequency get frequency;

  /// Stream of frequency mode changes.
  Stream<MarketTickFrequency> get frequencyChanges;

  /// Total ticks emitted since service creation.
  int get totalTicksEmitted;

  void start();
  void stop();
  void setFrequency(MarketTickFrequency frequency);
}
