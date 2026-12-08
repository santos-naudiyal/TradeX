import 'package:drift/native.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Profile stress test at 100 ticks/sec captures real frame timings', (tester) async {
    final deps = AppDependencies.create(
      database: AppDatabase(executor: NativeDatabase.memory()),
      marketDataService: MockMarketDataService(
        initialFrequency: MarketTickFrequency.stress10x,
      ),
    );

    final timings = <FrameTiming>[];
    void onTimings(List<FrameTiming> list) => timings.addAll(list);
    SchedulerBinding.instance.addTimingsCallback(onTimings);

    await tester.pumpWidget(TradeXApp(dependencies: deps));
    await tester.pump(const Duration(milliseconds: 200));

    // Exercise live ticks at 100/sec across Market, Watchlist, and Holdings.
    await Future<void>.delayed(const Duration(seconds: 2));
    await tester.pump();
    await tester.tap(find.text('Watchlist').last);
    await tester.pump(const Duration(milliseconds: 150));
    await Future<void>.delayed(const Duration(seconds: 1));
    await tester.pump();

    SchedulerBinding.instance.removeTimingsCallback(onTimings);

    final ticks = deps.marketRepository.totalTicksEmitted;
    expect(ticks, greaterThanOrEqualTo(150));

    if (timings.isNotEmpty) {
      final buildMs = timings
          .map((t) => t.buildDuration.inMicroseconds / 1000.0)
          .toList()
        ..sort();
      final rasterMs = timings
          .map((t) => t.rasterDuration.inMicroseconds / 1000.0)
          .toList()
        ..sort();
      final avgBuild =
          buildMs.reduce((a, b) => a + b) / buildMs.length;
      final p95Build = buildMs[(buildMs.length * 0.95).floor().clamp(0, buildMs.length - 1)];
      final avgRaster =
          rasterMs.reduce((a, b) => a + b) / rasterMs.length;
      final p95Raster = rasterMs[(rasterMs.length * 0.95).floor().clamp(0, rasterMs.length - 1)];

      debugPrint(
        'STRESS_10X_METRICS frames=${timings.length} ticks=$ticks '
        'avgBuildMs=${avgBuild.toStringAsFixed(2)} p95BuildMs=${p95Build.toStringAsFixed(2)} '
        'avgRasterMs=${avgRaster.toStringAsFixed(2)} p95RasterMs=${p95Raster.toStringAsFixed(2)}',
      );
    } else {
      debugPrint('STRESS_10X_METRICS frames=0 ticks=$ticks');
    }

    deps.marketDataService.stop();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    deps.marketDataService.dispose();
  });
}
