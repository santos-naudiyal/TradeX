import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/errors/app_exception.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/holdings/data/holdings_repository_impl.dart';
import 'package:tradex/features/orders/data/orders_repository_impl.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/data/trading_service_impl.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';
import 'package:tradex/features/wallet/data/wallet_repository_impl.dart';
import 'package:tradex/features/watchlist/data/watchlist_repository_impl.dart';
import 'package:path/path.dart' as p;

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });
  late AppDatabase db;
  late WatchlistRepositoryImpl watchlistRepo;
  late WalletRepositoryImpl walletRepo;
  late HoldingsRepositoryImpl holdingsRepo;
  late OrdersRepositoryImpl ordersRepo;
  late TradingServiceImpl tradingService;

  setUp(() {
    db = AppDatabase(
      executor: NativeDatabase.memory(),
      initialWalletPaise: AppConstants.defaultInitialWalletPaise,
      seedDefaultWatchlist: false,
    );
    watchlistRepo = WatchlistRepositoryImpl(db);
    walletRepo = WalletRepositoryImpl(db);
    holdingsRepo = HoldingsRepositoryImpl(db);
    ordersRepo = OrdersRepositoryImpl(db);
    tradingService = TradingServiceImpl(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Watchlist persistence', () {
    test('creates, renames, adds, prevents duplicates, reorders, removes, deletes', () async {
      final tech = await watchlistRepo.createWatchlist('Tech Leaders');
      expect(tech.name, 'Tech Leaders');
      expect(tech.symbols, isEmpty);

      // Duplicate watchlist name rejected
      await expectLater(
        watchlistRepo.createWatchlist('tech leaders'),
        throwsA(isA<WatchlistException>()),
      );

      // Add stocks
      await watchlistRepo.addStock(watchlistId: tech.id, symbol: 'TCS');
      await watchlistRepo.addStock(watchlistId: tech.id, symbol: 'INFY');
      await watchlistRepo.addStock(watchlistId: tech.id, symbol: 'RELIANCE');

      // Duplicate stock in same watchlist rejected
      await expectLater(
        watchlistRepo.addStock(watchlistId: tech.id, symbol: 'TCS'),
        throwsA(isA<DuplicateWatchlistStockException>()),
      );

      // Reorder stocks
      await watchlistRepo.reorderStocks(
        watchlistId: tech.id,
        orderedSymbols: ['RELIANCE', 'TCS', 'INFY'],
      );
      var all = await watchlistRepo.getAll();
      expect(all.single.symbols, ['RELIANCE', 'TCS', 'INFY']);

      // Rename
      await watchlistRepo.renameWatchlist(
        watchlistId: tech.id,
        name: 'Core Tech',
      );
      all = await watchlistRepo.getAll();
      expect(all.single.name, 'Core Tech');

      // Remove stock
      await watchlistRepo.removeStock(watchlistId: tech.id, symbol: 'TCS');
      all = await watchlistRepo.getAll();
      expect(all.single.symbols, ['RELIANCE', 'INFY']);

      // Delete watchlist
      await watchlistRepo.deleteWatchlist(tech.id);
      all = await watchlistRepo.getAll();
      expect(all, isEmpty);
    });
  });

  group('TradingService atomic transactions', () {
    test('buy deducts exact balance, creates & updates weighted avg holding, logs order', () async {
      final initialBalance = await walletRepo.getBalancePaise();
      expect(initialBalance, AppConstants.defaultInitialWalletPaise);

      // Buy 10 RELIANCE @ ₹2,900.00 (290000 paise) -> ₹29,000.00 (2900000 paise)
      final c1 = await tradingService.executeOrder(
        const TradeRequest(
          symbol: 'RELIANCE',
          side: OrderSide.buy,
          quantity: 10,
          executionPricePaise: 290000,
        ),
      );
      expect(c1.totalValuePaise, 2900000);
      expect(c1.updatedWalletBalancePaise, initialBalance - 2900000);
      expect(await walletRepo.getBalancePaise(), initialBalance - 2900000);

      var holding = await holdingsRepo.getHoldingBySymbol('RELIANCE');
      expect(holding?.quantity, 10);
      expect(holding?.averageCostPaise, 290000);

      // Buy 20 more RELIANCE @ ₹3,200.00 (320000 paise)
      // Weighted avg = (10*290000 + 20*320000) / 30 = 9300000 / 30 = 310000 paise
      final c2 = await tradingService.executeOrder(
        const TradeRequest(
          symbol: 'RELIANCE',
          side: OrderSide.buy,
          quantity: 20,
          executionPricePaise: 320000,
        ),
      );
      expect(c2.totalValuePaise, 6400000);
      holding = await holdingsRepo.getHoldingBySymbol('RELIANCE');
      expect(holding?.quantity, 30);
      expect(holding?.averageCostPaise, 310000);

      final orders = await ordersRepo.getOrders();
      expect(orders.length, 2);
      expect(orders.first.reference, c2.reference);
      expect(orders.last.reference, c1.reference);
    });

    test('sell credits wallet, reduces holding, and deletes holding at zero quantity', () async {
      await tradingService.executeOrder(
        const TradeRequest(
          symbol: 'TCS',
          side: OrderSide.buy,
          quantity: 5,
          executionPricePaise: 400000,
        ),
      );

      final balanceAfterBuy = await walletRepo.getBalancePaise();

      // Partial sell: 2 shares @ ₹4,200.00
      final sell1 = await tradingService.executeOrder(
        const TradeRequest(
          symbol: 'TCS',
          side: OrderSide.sell,
          quantity: 2,
          executionPricePaise: 420000,
        ),
      );
      expect(sell1.totalValuePaise, 840000);
      expect(
        await walletRepo.getBalancePaise(),
        balanceAfterBuy + 840000,
      );
      var holding = await holdingsRepo.getHoldingBySymbol('TCS');
      expect(holding?.quantity, 3);
      expect(holding?.averageCostPaise, 400000);

      // Full sell: remaining 3 shares
      await tradingService.executeOrder(
        const TradeRequest(
          symbol: 'TCS',
          side: OrderSide.sell,
          quantity: 3,
          executionPricePaise: 410000,
        ),
      );
      holding = await holdingsRepo.getHoldingBySymbol('TCS');
      expect(holding, isNull);
    });

    test('rejects insufficient balance and insufficient holdings without modifying DB', () async {
      // Wallet starts at ₹10,00,000.00 (100,000,000 paise).
      // Buying 1000 TCS @ ₹4,000.00 = ₹40,00,000.00 -> must fail.
      await expectLater(
        tradingService.executeOrder(
          const TradeRequest(
            symbol: 'TCS',
            side: OrderSide.buy,
            quantity: 1000,
            executionPricePaise: 400000,
          ),
        ),
        throwsA(isA<InsufficientBalanceException>()),
      );

      // Selling unheld stock -> must fail.
      await expectLater(
        tradingService.executeOrder(
          const TradeRequest(
            symbol: 'INFY',
            side: OrderSide.sell,
            quantity: 1,
            executionPricePaise: 180000,
          ),
        ),
        throwsA(isA<InsufficientHoldingsException>()),
      );

      expect(await walletRepo.getBalancePaise(), AppConstants.defaultInitialWalletPaise);
      expect(await holdingsRepo.getHoldings(), isEmpty);
      expect(await ordersRepo.getOrders(), isEmpty);
    });
  });

  group('SQLite restart persistence', () {
    test('restores watchlists, reordering, wallet, holdings, and orders after reopening file DB', () async {
      final tempDir = await Directory.systemTemp.createTemp('tradex_db_');
      final dbFile = File(p.join(tempDir.path, 'tradex_restart.sqlite'));

      // Session 1
      final db1 = AppDatabase(executor: NativeDatabase(dbFile));
      final wlRepo1 = WatchlistRepositoryImpl(db1);
      final trading1 = TradingServiceImpl(db1);

      final custom = await wlRepo1.createWatchlist('Long Term');
      await wlRepo1.addStock(watchlistId: custom.id, symbol: 'INFY');
      await wlRepo1.addStock(watchlistId: custom.id, symbol: 'TCS');
      await wlRepo1.reorderStocks(
        watchlistId: custom.id,
        orderedSymbols: ['TCS', 'INFY'],
      );

      final buy = await trading1.executeOrder(
        const TradeRequest(
          symbol: 'INFY',
          side: OrderSide.buy,
          quantity: 12,
          executionPricePaise: 185000,
        ),
      );
      await db1.close();

      // Session 2
      final db2 = AppDatabase(executor: NativeDatabase(dbFile));
      final wlRepo2 = WatchlistRepositoryImpl(db2);
      final walletRepo2 = WalletRepositoryImpl(db2);
      final holdingsRepo2 = HoldingsRepositoryImpl(db2);
      final ordersRepo2 = OrdersRepositoryImpl(db2);

      final watchlists = await wlRepo2.getAll();
      final restoredCustom = watchlists.firstWhere((w) => w.name == 'Long Term');
      expect(restoredCustom.symbols, ['TCS', 'INFY']);

      expect(
        await walletRepo2.getBalancePaise(),
        AppConstants.defaultInitialWalletPaise - buy.totalValuePaise,
      );
      final holding = await holdingsRepo2.getHoldingBySymbol('INFY');
      expect(holding?.quantity, 12);
      expect(holding?.averageCostPaise, 185000);

      final orders = await ordersRepo2.getOrders();
      expect(orders.length, 1);
      expect(orders.single.reference, buy.reference);

      await db2.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });
  });
}
