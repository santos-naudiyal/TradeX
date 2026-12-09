import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/app/theme/tradex_theme.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/splash/presentation/pages/splash_page.dart';
import 'package:tradex/shared/widgets/tradex_brand_mark.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets(
    'SplashPage renders TradeX branding cleanly on 360x640 and completes after duration',
    (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      var completed = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: TradeXTheme.light(),
          home: SplashPage(
            duration: const Duration(milliseconds: 400),
            onCompleted: () => completed = true,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(TradeXBrandMark), findsOneWidget);
      expect(find.text(AppConstants.appTagline), findsOneWidget);
      expect(
        find.text('NSE SIMULATED ENGINE  •  PAISE LEDGER'),
        findsOneWidget,
      );
      expect(completed, isFalse);

      await tester.pump(const Duration(milliseconds: 250));
      expect(completed, isTrue);
    },
  );

  testWidgets(
    'TradeXApp with showSplash=true boots on SplashPage then transitions to Market',
    (tester) async {
      final deps = AppDependencies.create(
        database: AppDatabase(
          executor: NativeDatabase.memory(),
          initialWalletPaise: AppConstants.defaultInitialWalletPaise,
        ),
        marketDataService: MockMarketDataService(random: Random(42)),
      );

      await tester.pumpWidget(
        TradeXApp(
          dependencies: deps,
          showSplash: true,
          splashDuration: const Duration(milliseconds: 300),
        ),
      );

      // Initially showing splash screen before market list.
      await tester.pump(const Duration(milliseconds: 120));
      expect(find.byType(SplashPage), findsOneWidget);
      expect(find.text('RELIANCE'), findsNothing);

      // After splash completes + fade transition settles, Market is visible.
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pump(const Duration(milliseconds: 400));
      deps.marketDataService.stop();

      expect(find.byType(SplashPage), findsNothing);
      expect(find.text('RELIANCE'), findsOneWidget);
      expect(find.textContaining('SIMULATED'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      deps.marketDataService.dispose();
    },
  );
}
