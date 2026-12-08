import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets('supports 360x640 compact screens and dark mode without overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final deps = AppDependencies.create(
      database: AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
      ),
      marketDataService: MockMarketDataService(random: Random(123)),
    );

    await tester.pumpWidget(
      TradeXApp(
        dependencies: deps,
        initialThemeMode: ThemeMode.dark,
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    deps.marketDataService.stop();

    // Visit every primary tab and verify zero overflow exceptions.
    for (final tab in ['Watchlist', 'Trade', 'Holdings', 'Orders', 'Market']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
    }

    // Open Settings and toggle Stress 10x + Light mode
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Market Tick Frequency (Debug Stress Mode)'), findsOneWidget);

    await tester.tap(find.text('Stress 10x'));
    await tester.pump(const Duration(milliseconds: 150));
    expect(deps.marketRepository.frequency, MarketTickFrequency.stress10x);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    deps.marketDataService.stop();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    deps.marketDataService.dispose();
  });

  testWidgets('handles 100 ticks/sec stress mode smoothly during scrolling and navigation', (tester) async {
    final deps = AppDependencies.create(
      database: AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
      ),
      marketDataService: MockMarketDataService(
        random: Random(7),
        initialFrequency: MarketTickFrequency.stress10x,
      ),
    );

    await tester.pumpWidget(TradeXApp(dependencies: deps));
    // Run 300ms of 100 ticks/sec live updates while scrolling Market list.
    await tester.pump(const Duration(milliseconds: 100));
    await tester.drag(find.byType(ListView).last, const Offset(0, -250));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Watchlist').last);
    await tester.pump(const Duration(milliseconds: 100));

    expect(deps.marketRepository.totalTicksEmitted, greaterThanOrEqualTo(20));

    deps.marketDataService.stop();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    deps.marketDataService.dispose();
  });
}
