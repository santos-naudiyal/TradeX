import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/app/theme/tradex_theme.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/market_repository_impl.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/features/market/presentation/widgets/market_widgets.dart';
import 'package:tradex/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:tradex/features/watchlist/presentation/widgets/watchlist_widgets.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets('only affected stock cell rebuilds when a single stock ticks', (tester) async {
    final service = MockMarketDataService(random: Random(42));
    final marketRepo = MarketRepositoryImpl(service);

    var relianceBuilds = 0;
    var tcsBuilds = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: TradeXTheme.light(),
        home: BlocProvider(
          create: (_) =>
              MarketBloc(marketRepo)..add(const MarketEvent.started()),
          child: Scaffold(
            body: Column(
              children: [
                BlocSelector<MarketBloc, MarketState, StockQuote>(
                  selector: (s) => s.quotes['RELIANCE']!,
                  builder: (context, quote) {
                    relianceBuilds++;
                    return MarketStockRow(
                      key: const ValueKey('market_row_RELIANCE'),
                      symbol: 'RELIANCE',
                      onTap: () {},
                    );
                  },
                ),
                BlocSelector<MarketBloc, MarketState, StockQuote>(
                  selector: (s) => s.quotes['TCS']!,
                  builder: (context, quote) {
                    tcsBuilds++;
                    return MarketStockRow(
                      key: const ValueKey('market_row_TCS'),
                      symbol: 'TCS',
                      onTap: () {},
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 20));
    service.stop();

    final initialRelianceBuilds = relianceBuilds;
    final initialTcsBuilds = tcsBuilds;

    // Step ONLY RELIANCE 3 times
    service.stepSymbol('RELIANCE');
    await tester.pump(const Duration(milliseconds: 20));
    service.stepSymbol('RELIANCE');
    await tester.pump(const Duration(milliseconds: 20));
    service.stepSymbol('RELIANCE');
    await tester.pump(const Duration(milliseconds: 20));

    expect(relianceBuilds, initialRelianceBuilds + 3);
    expect(tcsBuilds, initialTcsBuilds); // TCS did NOT rebuild!

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    service.dispose();
  });

  testWidgets('reordering watchlist preserves symbol-keyed live price bindings', (tester) async {
    final service = MockMarketDataService(random: Random(99));
    final db = AppDatabase(
      executor: NativeDatabase.memory(),
      initialWalletPaise: AppConstants.defaultInitialWalletPaise,
      seedDefaultWatchlist: false,
    );
    final deps = AppDependencies.create(
      database: db,
      marketDataService: service,
    );

    final created = await deps.watchlistRepository.createWatchlist('Focus');
    await deps.watchlistRepository.addStock(
      watchlistId: created.id,
      symbol: 'RELIANCE',
    );
    await deps.watchlistRepository.addStock(
      watchlistId: created.id,
      symbol: 'TCS',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: TradeXTheme.light(),
        home: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  MarketBloc(deps.marketRepository)
                    ..add(const MarketEvent.started()),
            ),
            BlocProvider(
              create: (_) =>
                  WatchlistBloc(deps.watchlistRepository)
                    ..add(const WatchlistEvent.started()),
            ),
          ],
          child: Scaffold(
            body: BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, state) {
                final wl = state.selectedWatchlist;
                if (wl == null) return const SizedBox.shrink();
                return ReorderableListView.builder(
                  buildDefaultDragHandles: false,
                  itemCount: wl.symbols.length,
                  onReorder: (oldIndex, newIndex) {
                    context.read<WatchlistBloc>().add(
                      WatchlistEvent.stocksReordered(
                        watchlistId: wl.id,
                        oldIndex: oldIndex,
                        newIndex: newIndex,
                      ),
                    );
                  },
                  itemBuilder: (context, index) {
                    final sym = wl.symbols[index];
                    return WatchlistStockRow(
                      key: ValueKey('wl_${wl.id}_$sym'),
                      symbol: sym,
                      index: index,
                      onTap: () {},
                      onRemove: () {},
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 50));
    service.stop();

    // Reorder: move RELIANCE (index 0) after TCS (newIndex 2 -> final index 1)
    final ctx = tester.element(find.byType(ReorderableListView));
    final watchlistBloc = ctx.read<WatchlistBloc>();
    watchlistBloc.add(
      WatchlistEvent.stocksReordered(
        watchlistId: created.id,
        oldIndex: 0,
        newIndex: 2,
      ),
    );
    await tester.pumpAndSettle();

    // Verify order is now ['TCS', 'RELIANCE']
    expect(watchlistBloc.state.selectedWatchlist!.symbols, ['TCS', 'RELIANCE']);

    // Tick TCS and verify TCS row displays TCS's updated price, not RELIANCE's
    final tcsTick = service.stepSymbol('TCS');
    await tester.pump(const Duration(milliseconds: 40));

    final tcsRowFinder = find.byKey(ValueKey('wl_${created.id}_TCS'));
    expect(
      find.descendant(
        of: tcsRowFinder,
        matching: find.text(tcsTick.formattedLtp),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    deps.marketDataService.dispose();
  });
}
