import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';

void main() {
  group('MockMarketDataService', () {
    test('initializes all 10 supported stocks from StockMaster', () {
      final service = MockMarketDataService(random: Random(42));
      addTearDown(service.dispose);

      expect(service.currentQuotes.length, 10);
      for (final stock in StockMaster.stocks) {
        final quote = service.getQuote(stock.symbol);
        expect(quote.symbol, stock.symbol);
        expect(quote.companyName, stock.companyName);
        expect(quote.ltpPaise, stock.startingPricePaise);
        expect(quote.openPricePaise, stock.startingPricePaise);
        expect(quote.changePaise, 0);
        expect(quote.tickDirection, PriceDirection.unchanged);
      }
    });

    test('produces deterministic ticks with seeded random and valid bounds', () async {
      final serviceA = MockMarketDataService(random: Random(42));
      final serviceB = MockMarketDataService(random: Random(42));
      addTearDown(() {
        serviceA.dispose();
        serviceB.dispose();
      });

      final emitted = <StockQuote>[];
      final sub = serviceA.tickStream.listen(emitted.add);
      addTearDown(sub.cancel);

      for (var i = 0; i < 20; i++) {
        final qA = serviceA.stepSymbol('RELIANCE');
        final qB = serviceB.stepSymbol('RELIANCE');
        expect(qA.ltpPaise, qB.ltpPaise);
        expect(qA.ltpPaise, greaterThanOrEqualTo(AppConstants.minStockPricePaise));
        expect(qA.ltpPaise % 5, 0); // 5 paise NSE tick alignment
        expect(qA.changePaise, qA.ltpPaise - qA.openPricePaise);
      }

      await Future<void>.delayed(Duration.zero);
      expect(emitted.length, 20);
      expect(serviceA.totalTicksEmitted, 20);
    });

    test('supports stress frequency rates >= 50 ticks/sec overall', () async {
      final service = MockMarketDataService(
        random: Random(7),
        initialFrequency: MarketTickFrequency.stress5x,
      );
      addTearDown(service.dispose);

      expect(MarketTickFrequency.stress5x.ticksPerSecondPerStock, 5);
      expect(MarketTickFrequency.stress5x.totalTicksPerSecond, 50);
      expect(MarketTickFrequency.stress10x.ticksPerSecondPerStock, 10);
      expect(MarketTickFrequency.stress10x.totalTicksPerSecond, 100);

      service.start();
      await Future<void>.delayed(const Duration(milliseconds: 260));
      service.stop();

      // At 50 ticks/sec over 260ms, expect multiple ticks emitted smoothly.
      expect(service.totalTicksEmitted, greaterThanOrEqualTo(8));
    });
  });
}
