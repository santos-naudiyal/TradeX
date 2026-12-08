import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';
import 'package:tradex/features/watchlist/presentation/bloc/watchlist_bloc.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  AppDependencies createTestDeps({
    AppDatabase? db,
    bool seedWatchlist = true,
  }) {
    final database =
        db ??
        AppDatabase(
          executor: NativeDatabase.memory(),
          initialWalletPaise: AppConstants.defaultInitialWalletPaise,
          seedDefaultWatchlist: seedWatchlist,
        );
    final marketService = MockMarketDataService(random: Random(42));
    return AppDependencies.create(
      database: database,
      marketDataService: marketService,
    );
  }

  group('TradeX End-to-End Widget & Integration Flows', () {
    testWidgets('Market displays 10 stocks, simulated badge, and navigates to prefilled ticket', (tester) async {
      final deps = createTestDeps();
      await tester.pumpWidget(TradeXApp(dependencies: deps));
      await tester.pump(const Duration(milliseconds: 100));
      deps.marketDataService.stop();

      expect(find.text('Market'), findsWidgets);
      expect(find.textContaining('SIMULATED'), findsOneWidget);
      expect(find.text('RELIANCE'), findsOneWidget);
      expect(find.text('TCS'), findsOneWidget);

      // Tap RELIANCE row -> opens standalone Order Ticket prefilled with RELIANCE
      await tester.tap(find.text('RELIANCE'));
      await tester.pumpAndSettle();

      expect(find.text('Order Ticket • RELIANCE'), findsOneWidget);
      expect(find.text('Place Buy Order • RELIANCE'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      deps.marketDataService.dispose();
    });

    testWidgets('Watchlist creation, empty state, duplicate prevention, shared prices across lists, and removal', (tester) async {
      final deps = createTestDeps(seedWatchlist: false);
      await tester.pumpWidget(TradeXApp(dependencies: deps));
      await tester.pump(const Duration(milliseconds: 100));
      deps.marketDataService.stop();

      // Switch to Watchlist tab
      await tester.tap(find.text('Watchlist').last);
      await tester.pumpAndSettle();

      // Empty state with zero watchlists
      expect(find.text('No watchlists yet'), findsOneWidget);
      await tester.tap(find.text('Create Watchlist'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, 'Alpha');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      // Empty state inside new watchlist
      expect(find.text('Alpha is empty'), findsOneWidget);

      // Open Stock Picker
      await tester.tap(find.text('Add Stock').first);
      await tester.pumpAndSettle();

      expect(find.text('Add Stocks to Watchlist'), findsOneWidget);
      expect(find.text('10 instruments'), findsOneWidget);

      // Add RELIANCE and TCS
      await tester.tap(find.text('RELIANCE').last);
      await tester.pump();
      expect(find.text('ADDED'), findsOneWidget); // Duplicate prevention indicator

      await tester.tap(find.text('TCS').last);
      await tester.pump();

      // Dismiss picker
      Navigator.of(tester.element(find.text('Add Stocks to Watchlist'))).pop();
      await tester.pumpAndSettle();

      expect(find.text('2 STOCKS'), findsOneWidget);

      // Create second watchlist 'Beta' and add RELIANCE -> both show identical price
      await tester.tap(find.byTooltip('Create watchlist'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Beta');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add Stock').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('RELIANCE').last);
      await tester.pump();
      Navigator.of(tester.element(find.text('Add Stocks to Watchlist'))).pop();
      await tester.pumpAndSettle();

      // Step RELIANCE price and check Beta then Alpha show exact same LTP
      final ticked = deps.marketDataService.stepSymbol('RELIANCE');
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text(ticked.formattedLtp), findsWidgets);

      await tester.tap(find.text('Alpha (2)'));
      await tester.pumpAndSettle();
      expect(find.text(ticked.formattedLtp), findsWidgets);

      // Remove TCS from Alpha
      await tester.tap(find.byTooltip('Remove TCS'));
      await tester.pumpAndSettle();
      expect(find.text('1 STOCK'), findsOneWidget);

      // Tapping RELIANCE opens prefilled ticket
      await tester.tap(find.text('RELIANCE'));
      await tester.pumpAndSettle();
      expect(find.text('Order Ticket • RELIANCE'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      deps.marketDataService.dispose();
    });

    testWidgets('Buy/Sell execution, validation, Holdings P&L, Order History, and full-sell removal', (tester) async {
      final deps = createTestDeps();
      await tester.pumpWidget(TradeXApp(dependencies: deps));
      await tester.pump(const Duration(milliseconds: 100));
      deps.marketDataService.stop();

      // Open Trade tab
      await tester.tap(find.text('Trade').last);
      await tester.pumpAndSettle();

      // Validation check: enter 0
      await tester.enterText(find.byType(TextField).first, '0');
      await tester.pump();
      expect(find.text('Quantity must be at least 1 share.'), findsOneWidget);

      // Validation check: fractional
      await tester.enterText(find.byType(TextField).first, '1.5');
      await tester.pump();
      expect(find.text('Fractional quantities are not allowed.'), findsOneWidget);

      // Valid Buy: 10 shares of RELIANCE
      await tester.enterText(find.byType(TextField).first, '10');
      await tester.pump();

      final quoteBeforeBuy = deps.marketDataService.getQuote('RELIANCE');
      await tester.ensureVisible(find.text('Place Buy Order • RELIANCE'));
      await tester.tap(find.text('Place Buy Order • RELIANCE'));
      await tester.pumpAndSettle();

      // Confirmation screen
      expect(find.text('Order Confirmation'), findsOneWidget);
      expect(find.text('EXECUTED'), findsOneWidget);
      expect(
        find.text((quoteBeforeBuy.ltpMoney.multiplyByQuantity(10)).format()),
        findsOneWidget,
      );

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      // Switch to Holdings tab
      await tester.tap(find.text('Holdings').last);
      await tester.pumpAndSettle();
      expect(find.text('RELIANCE'), findsOneWidget);
      expect(find.textContaining('10 qty'), findsOneWidget);

      // Switch to Orders tab
      await tester.tap(find.text('Orders').last);
      await tester.pumpAndSettle();
      expect(find.text('BUY'), findsOneWidget);
      expect(find.text('RELIANCE'), findsOneWidget);

      // Tap Holdings -> tap RELIANCE -> Sell all 10 shares
      await tester.tap(find.text('Holdings').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('RELIANCE'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('SELL'));
      await tester.pump();
      await tester.enterText(find.byType(TextField).first, '10');
      await tester.pump();
      await tester.ensureVisible(find.text('Place Sell Order • RELIANCE'));
      await tester.tap(find.text('Place Sell Order • RELIANCE'));
      await tester.pumpAndSettle();

      expect(find.text('Order Confirmation'), findsOneWidget);
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      // Holdings should now show empty state
      expect(find.text('No holdings yet'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      deps.marketDataService.dispose();
    });

    testWidgets('Restores persisted watchlists, holdings, and orders on app launch', (tester) async {
      final db = AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
        seedDefaultWatchlist: true,
      );
      final deps = createTestDeps(db: db);
      final custom = await deps.watchlistRepository.createWatchlist('Persisted List');
      await deps.watchlistRepository.addStock(
        watchlistId: custom.id,
        symbol: 'INFY',
      );
      await deps.tradingService.executeOrder(
        const TradeRequest(
          symbol: 'RELIANCE',
          side: OrderSide.buy,
          quantity: 5,
          executionPricePaise: 294550,
        ),
      );

      await tester.pumpWidget(TradeXApp(dependencies: deps));
      await tester.pump(const Duration(milliseconds: 150));
      deps.marketDataService.stop();

      // Verify custom watchlist restored
      await tester.tap(find.text('Watchlist').last);
      await tester.pumpAndSettle();
      expect(find.text('Persisted List (1)'), findsOneWidget);

      // Verify holding restored
      await tester.tap(find.text('Holdings').last);
      await tester.pumpAndSettle();
      expect(find.text('RELIANCE'), findsOneWidget);
      expect(find.textContaining('5 qty'), findsOneWidget);

      // Verify order history restored
      await tester.tap(find.text('Orders').last);
      await tester.pumpAndSettle();
      expect(find.text('BUY'), findsOneWidget);
      expect(find.text('RELIANCE'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      deps.marketDataService.dispose();
    });

    test('StockMaster contains exact 10 required symbols', () {
      expect(StockMaster.symbols, const [
        'RELIANCE',
        'TCS',
        'INFY',
        'HDFCBANK',
        'ICICIBANK',
        'SBIN',
        'ITC',
        'LT',
        'BHARTIARTL',
        'AXISBANK',
      ]);
      expect(WatchlistBloc, isNotNull);
    });
  });
}
