import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/domain/repositories/market_repository.dart';

/// Repository facade over the centralized [MockMarketDataService].
class MarketRepositoryImpl implements MarketRepository {
  MarketRepositoryImpl(this._service);

  final MockMarketDataService _service;

  @override
  Map<String, StockQuote> get currentQuotes => _service.currentQuotes;

  @override
  StockQuote getQuote(String symbol) => _service.getQuote(symbol);

  @override
  Stream<StockQuote> get quoteUpdates => _service.tickStream;

  @override
  MarketTickFrequency get frequency => _service.frequency;

  @override
  Stream<MarketTickFrequency> get frequencyChanges => _service.frequencyStream;

  @override
  int get totalTicksEmitted => _service.totalTicksEmitted;

  @override
  void start() => _service.start();

  @override
  void stop() => _service.stop();

  @override
  void setFrequency(MarketTickFrequency frequency) =>
      _service.setFrequency(frequency);
}
