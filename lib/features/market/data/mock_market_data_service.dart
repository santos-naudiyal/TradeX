import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/utils/percentage_utils.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';

/// Centralized simulated market-data engine.
///
/// Maintains a single source of truth for all 10 supported stocks keyed by symbol.
/// Generates realistic, bounded, NSE-style 5-paise-aligned ticks using integer arithmetic.
class MockMarketDataService {
  MockMarketDataService({
    Random? random,
    MarketTickFrequency initialFrequency = MarketTickFrequency.normal,
    DateTime Function()? nowProvider,
  }) : _random = random ?? Random(),
       _frequency = initialFrequency,
       _now = nowProvider ?? DateTime.now {
    final initTime = _now();
    for (final stock in StockMaster.stocks) {
      _quotes[stock.symbol] = StockQuote(
        symbol: stock.symbol,
        companyName: stock.companyName,
        openPricePaise: stock.startingPricePaise,
        previousPricePaise: stock.startingPricePaise,
        ltpPaise: stock.startingPricePaise,
        changePaise: 0,
        changeBasisPoints: 0,
        tickDirection: PriceDirection.unchanged,
        dayDirection: PriceDirection.unchanged,
        sequence: 0,
        updatedAt: initTime,
      );
    }
  }

  static const int _tickStepPaise = 5; // ₹0.05 tick size
  static const int _maxMoveBpsPerTick = 28; // ±0.28% max per tick
  static const int _meanReversionThresholdBps = 500; // ±5.00%

  final Random _random;
  final DateTime Function() _now;
  final Map<String, StockQuote> _quotes = {};
  final StreamController<StockQuote> _tickController =
      StreamController<StockQuote>.broadcast();
  final StreamController<MarketTickFrequency> _frequencyController =
      StreamController<MarketTickFrequency>.broadcast();

  Timer? _timer;
  MarketTickFrequency _frequency;
  int _roundRobinIndex = 0;
  int _totalTicksEmitted = 0;
  bool _disposed = false;

  Map<String, StockQuote> get currentQuotes => Map.unmodifiable(_quotes);

  StockQuote getQuote(String symbol) {
    final normalized = symbol.trim().toUpperCase();
    final quote = _quotes[normalized];
    if (quote == null) {
      StockMaster.requireBySymbol(symbol);
      throw StateError('Missing quote for $normalized');
    }
    return quote;
  }

  Stream<StockQuote> get tickStream => _tickController.stream;

  Stream<MarketTickFrequency> get frequencyStream =>
      _frequencyController.stream;

  MarketTickFrequency get frequency => _frequency;

  int get totalTicksEmitted => _totalTicksEmitted;

  bool get isRunning => _timer?.isActive ?? false;

  void start() {
    if (_disposed || isRunning) return;
    _timer = Timer.periodic(_frequency.interval, (_) => _onTimerTick());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void setFrequency(MarketTickFrequency nextFrequency) {
    if (_disposed || _frequency == nextFrequency) return;
    _frequency = nextFrequency;
    _frequencyController.add(nextFrequency);
    if (isRunning) {
      stop();
      start();
    }
  }

  void _onTimerTick() {
    if (_disposed) return;
    final symbols = StockMaster.symbols;
    for (var i = 0; i < _frequency.stocksPerTimerTick; i++) {
      final symbol = symbols[_roundRobinIndex % symbols.length];
      _roundRobinIndex = (_roundRobinIndex + 1) % symbols.length;
      stepSymbol(symbol);
    }
  }

  /// Generates and emits the next quote tick for [symbol].
  ///
  /// Exposed with `@visibleForTesting` so tests can verify deterministic price
  /// evolution without relying on wall-clock timers.
  @visibleForTesting
  StockQuote stepSymbol(String symbol) {
    final current = getQuote(symbol);
    final nextPricePaise = _computeNextPricePaise(current);
    final changePaise = nextPricePaise - current.openPricePaise;
    final changeBps = PercentageUtils.calculateBasisPoints(
      deltaPaise: changePaise,
      basePaise: current.openPricePaise,
    );

    final tickDirection = nextPricePaise > current.ltpPaise
        ? PriceDirection.up
        : nextPricePaise < current.ltpPaise
        ? PriceDirection.down
        : PriceDirection.unchanged;

    final dayDirection = changePaise > 0
        ? PriceDirection.up
        : changePaise < 0
        ? PriceDirection.down
        : PriceDirection.unchanged;

    final updated = StockQuote(
      symbol: current.symbol,
      companyName: current.companyName,
      openPricePaise: current.openPricePaise,
      previousPricePaise: current.ltpPaise,
      ltpPaise: nextPricePaise,
      changePaise: changePaise,
      changeBasisPoints: changeBps,
      tickDirection: tickDirection,
      dayDirection: dayDirection,
      sequence: current.sequence + 1,
      updatedAt: _now(),
    );

    _quotes[current.symbol] = updated;
    _totalTicksEmitted++;
    if (!_tickController.isClosed) {
      _tickController.add(updated);
    }
    return updated;
  }

  int _computeNextPricePaise(StockQuote current) {
    // Random integer bps in [-_maxMoveBpsPerTick, +_maxMoveBpsPerTick].
    var moveBps =
        _random.nextInt(_maxMoveBpsPerTick * 2 + 1) - _maxMoveBpsPerTick;

    // Apply mild mean reversion when price drifts beyond ±5% from open.
    if (current.changeBasisPoints > _meanReversionThresholdBps && moveBps > 0) {
      moveBps = -moveBps ~/ 2 - 4;
    } else if (current.changeBasisPoints < -_meanReversionThresholdBps &&
        moveBps < 0) {
      moveBps = -moveBps ~/ 2 + 4;
    }

    // Scale to paise and snap to ₹0.05 (5 paise) NSE tick increment.
    final rawDelta = (current.ltpPaise * moveBps) ~/ 10000;
    var snappedDelta = (rawDelta ~/ _tickStepPaise) * _tickStepPaise;

    if (snappedDelta == 0) {
      snappedDelta = moveBps >= 0 ? _tickStepPaise : -_tickStepPaise;
    }

    final candidate = current.ltpPaise + snappedDelta;
    if (candidate < AppConstants.minStockPricePaise) {
      return AppConstants.minStockPricePaise;
    }
    return candidate;
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    stop();
    _tickController.close();
    _frequencyController.close();
  }
}
