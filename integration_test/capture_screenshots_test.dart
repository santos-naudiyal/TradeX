import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/app/theme/theme_cubit.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture real mobile-sized UI screenshots', (tester) async {
    final boundaryKey = GlobalKey();
    final outDir = Directory(p.join(Directory.current.path, 'docs', 'screenshots'));
    await outDir.create(recursive: true);

    Future<void> saveShot(String name) async {
      await tester.pump(const Duration(milliseconds: 80));
      final boundary =
          boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();
      await File(p.join(outDir.path, name)).writeAsBytes(bytes);
    }

    final deps = AppDependencies.create(
      database: AppDatabase(
        executor: NativeDatabase.memory(),
        initialWalletPaise: AppConstants.defaultInitialWalletPaise,
      ),
      marketDataService: MockMarketDataService(random: Random(42)),
    );

    await tester.pumpWidget(
      Center(
        child: SizedBox(
          width: 412,
          height: 892,
          child: RepaintBoundary(
            key: boundaryKey,
            child: TradeXApp(dependencies: deps),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    // Step a few ticks so market has realistic +/- movements
    for (final sym in ['RELIANCE', 'TCS', 'INFY', 'HDFCBANK', 'ICICIBANK', 'SBIN', 'ITC']) {
      deps.marketDataService.stepSymbol(sym);
    }
    deps.marketDataService.stop();
    await tester.pump(const Duration(milliseconds: 450));

    // 1. Market Light
    await saveShot('01_market_light.png');

    // 2. Watchlist
    await tester.tap(find.text('Watchlist').last);
    await tester.pumpAndSettle();
    await saveShot('02_watchlist.png');

    // 3. Order Ticket (tap RELIANCE from Watchlist)
    await tester.tap(find.text('RELIANCE'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '12');
    await tester.pump();
    await saveShot('03_order_ticket.png');

    // 4. Order Confirmation
    await tester.ensureVisible(find.text('Place Buy Order • RELIANCE'));
    await tester.tap(find.text('Place Buy Order • RELIANCE'));
    await tester.pumpAndSettle();
    await saveShot('04_order_confirmation.png');

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    // Buy a second stock (TCS) so Holdings looks rich
    await tester.tap(find.text('Market').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('TCS'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '8');
    await tester.pump();
    await tester.ensureVisible(find.text('Place Buy Order • TCS'));
    await tester.tap(find.text('Place Buy Order • TCS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    // Step prices so Holdings show live P&L
    deps.marketDataService.stepSymbol('RELIANCE');
    deps.marketDataService.stepSymbol('TCS');
    await tester.pump(const Duration(milliseconds: 450));

    // 5. Holdings
    await tester.tap(find.text('Holdings').last);
    await tester.pumpAndSettle();
    await saveShot('05_holdings.png');

    // 6. Orders
    await tester.tap(find.text('Orders').last);
    await tester.pumpAndSettle();
    await saveShot('06_orders.png');

    // 7. Market Dark
    await tester.tap(find.text('Market').last);
    await tester.pumpAndSettle();
    final scaffoldCtx = tester.element(find.text('Market').first);
    scaffoldCtx.read<ThemeCubit>().setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();
    await saveShot('07_market_dark.png');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await deps.dispose();
  });
}
