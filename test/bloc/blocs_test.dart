import 'dart:math';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/holdings/data/holdings_repository_impl.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/presentation/bloc/holdings_bloc.dart';
import 'package:tradex/features/market/data/market_repository_impl.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/data/trading_service_impl.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';
import 'package:tradex/features/trading/presentation/bloc/order_ticket_bloc.dart';
import 'package:tradex/features/wallet/data/wallet_repository_impl.dart';

void main() {
  group('MarketBloc', () {
    late MockMarketDataService service;
    late MarketRepositoryImpl repo;

    setUp(() {
      service = MockMarketDataService(random: Random(42));
      repo = MarketRepositoryImpl(service);
    });

    tearDown(() {
      service.dispose();
    });

    test('filters supported stocks and updates individual quotes on ticks', () async {
      final bloc = MarketBloc(repo);
      addTearDown(bloc.close);

      bloc.add(const MarketEvent.started());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      service.stop(); // Freeze timer so we control steps deterministically.

      final beforeLtp = bloc.state.quotes['RELIANCE']!.ltpPaise;
      final nextQuote = service.stepSymbol('RELIANCE');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.quotes['RELIANCE']!.ltpPaise, nextQuote.ltpPaise);
      expect(bloc.state.quotes['RELIANCE']!.ltpPaise, isNot(beforeLtp));

      bloc.add(const MarketEvent.searchChanged('hdfc'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.visibleSymbols, ['HDFCBANK']);

      bloc.add(const MarketEvent.searchChanged(''));
      bloc.add(const MarketEvent.sortChanged(MarketSortOption.symbolAsc));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.visibleSymbols.first, 'AXISBANK');
      expect(bloc.state.visibleSymbols.last, 'TCS');
    });
  });

  group('OrderTicketBloc', () {
    late AppDatabase db;
    late MockMarketDataService marketService;
    late MarketRepositoryImpl marketRepo;
    late WalletRepositoryImpl walletRepo;
    late HoldingsRepositoryImpl holdingsRepo;
    late TradingServiceImpl tradingService;

    setUp(() {
      db = AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
        seedDefaultWatchlist: false,
      );
      marketService = MockMarketDataService(random: Random(9));
      marketRepo = MarketRepositoryImpl(marketService);
      walletRepo = WalletRepositoryImpl(db);
      holdingsRepo = HoldingsRepositoryImpl(db);
      tradingService = TradingServiceImpl(db);
    });

    tearDown(() async {
      marketService.dispose();
      await db.close();
    });

    test('validates empty, zero, negative, fractional, insufficient balance, and excess sell', () async {
      final bloc = OrderTicketBloc(
        marketRepository: marketRepo,
        walletRepository: walletRepo,
        holdingsRepository: holdingsRepo,
        tradingService: tradingService,
        initialSymbol: 'RELIANCE',
      );
      addTearDown(bloc.close);

      bloc.add(const OrderTicketEvent.started(symbol: 'RELIANCE'));
      await Future<void>.delayed(const Duration(milliseconds: 30));

      // Empty
      bloc.add(const OrderTicketEvent.quantityChanged(''));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);
      expect(bloc.state.validationError, isNotNull);

      // Zero
      bloc.add(const OrderTicketEvent.quantityChanged('0'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);

      // Negative
      bloc.add(const OrderTicketEvent.quantityChanged('-3'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);

      // Fractional
      bloc.add(const OrderTicketEvent.quantityChanged('2.5'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);

      // Insufficient balance (1000 shares * ~2945.50 > 10,00,000)
      bloc.add(const OrderTicketEvent.quantityChanged('1000'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);
      expect(bloc.state.validationError, contains('Insufficient wallet balance'));

      // Sell without holdings
      bloc.add(const OrderTicketEvent.sideChanged(OrderSide.sell));
      bloc.add(const OrderTicketEvent.quantityChanged('1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.canSubmit, isFalse);
      expect(bloc.state.validationError, contains('do not hold'));
    });

    test('projected value updates live with LTP and executes atomic order', () async {
      final bloc = OrderTicketBloc(
        marketRepository: marketRepo,
        walletRepository: walletRepo,
        holdingsRepository: holdingsRepo,
        tradingService: tradingService,
        initialSymbol: 'INFY',
      );
      addTearDown(bloc.close);

      bloc.add(const OrderTicketEvent.started(symbol: 'INFY'));
      bloc.add(const OrderTicketEvent.quantityChanged('10'));
      await Future<void>.delayed(const Duration(milliseconds: 30));

      final initialProjected = bloc.state.projectedTotalPaise;
      final tickedQuote = marketService.stepSymbol('INFY');
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(bloc.state.quote.ltpPaise, tickedQuote.ltpPaise);
      expect(bloc.state.projectedTotalPaise, tickedQuote.ltpPaise * 10);
      expect(bloc.state.projectedTotalPaise, isNot(initialProjected));

      bloc.add(const OrderTicketEvent.submitted());
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(bloc.state.confirmation, isNotNull);
      expect(bloc.state.confirmation!.executionPricePaise, tickedQuote.ltpPaise);
      expect(bloc.state.confirmation!.totalValuePaise, tickedQuote.ltpPaise * 10);
    });
  });

  group('HoldingsBloc', () {
    late AppDatabase db;
    late MockMarketDataService marketService;
    late MarketRepositoryImpl marketRepo;
    late HoldingsRepositoryImpl holdingsRepo;
    late TradingServiceImpl tradingService;

    setUp(() {
      db = AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
        seedDefaultWatchlist: false,
      );
      marketService = MockMarketDataService(random: Random(11));
      marketRepo = MarketRepositoryImpl(marketService);
      holdingsRepo = HoldingsRepositoryImpl(db);
      tradingService = TradingServiceImpl(db);
    });

    tearDown(() async {
      marketService.dispose();
      await db.close();
    });

    blocTest<HoldingsBloc, HoldingsState>(
      'supports sorting modes and updates summary when held stocks tick',
      build: () => HoldingsBloc(
        holdingsRepository: holdingsRepo,
        marketRepository: marketRepo,
      ),
      act: (bloc) async {
        await tradingService.executeOrder(
          const TradeRequest(
            symbol: 'RELIANCE',
            side: OrderSide.buy,
            quantity: 5,
            executionPricePaise: 290000,
          ),
        );
        await tradingService.executeOrder(
          const TradeRequest(
            symbol: 'TCS',
            side: OrderSide.buy,
            quantity: 2,
            executionPricePaise: 420000,
          ),
        );
        bloc.add(const HoldingsEvent.started());
        await Future<void>.delayed(const Duration(milliseconds: 30));
        bloc.add(const HoldingsEvent.sortChanged(HoldingsSortOption.symbolAsc));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        marketService.stepSymbol('RELIANCE');
        await Future<void>.delayed(const Duration(milliseconds: 20));
      },
      verify: (bloc) {
        expect(bloc.state.orderedSymbols, ['RELIANCE', 'TCS']);
        expect(bloc.state.summary.holdingsCount, 2);
      },
    );
  });
}
