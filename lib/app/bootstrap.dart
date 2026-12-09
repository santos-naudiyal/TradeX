import 'dart:async';
import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:tradex/app/app.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';

const bool _runProfileBenchmark = bool.fromEnvironment(
  'TRADEX_PROFILE_BENCHMARK',
);

/// Initializes dependencies and launches TradeX cleanly.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dependencies = AppDependencies.create(
    marketDataService: _runProfileBenchmark
        ? MockMarketDataService(
            initialFrequency: MarketTickFrequency.stress10x,
          )
        : null,
  );

  if (_runProfileBenchmark) {
    _attachProfileBenchmark(dependencies);
  }

  runApp(
    TradeXApp(
      dependencies: dependencies,
      showSplash: !_runProfileBenchmark,
    ),
  );
}

void _attachProfileBenchmark(AppDependencies deps) {
  final timings = <FrameTiming>[];
  void onTimings(List<FrameTiming> list) => timings.addAll(list);
  SchedulerBinding.instance.addTimingsCallback(onTimings);

  Timer(const Duration(seconds: 4), () async {
    SchedulerBinding.instance.removeTimingsCallback(onTimings);
    final ticks = deps.marketRepository.totalTicksEmitted;
    if (timings.isNotEmpty) {
      final buildMs = timings
          .map((t) => t.buildDuration.inMicroseconds / 1000.0)
          .toList()
        ..sort();
      final rasterMs = timings
          .map((t) => t.rasterDuration.inMicroseconds / 1000.0)
          .toList()
        ..sort();
      final avgBuild = buildMs.reduce((a, b) => a + b) / buildMs.length;
      final p95Build =
          buildMs[(buildMs.length * 0.95).floor().clamp(0, buildMs.length - 1)];
      final avgRaster = rasterMs.reduce((a, b) => a + b) / rasterMs.length;
      final p95Raster = rasterMs[
          (rasterMs.length * 0.95).floor().clamp(0, rasterMs.length - 1)];

      final msg =
          'TRADEX_PROFILE_STRESS_10X frames=${timings.length} ticks=$ticks '
          'avgBuildMs=${avgBuild.toStringAsFixed(2)} p95BuildMs=${p95Build.toStringAsFixed(2)} '
          'avgRasterMs=${avgRaster.toStringAsFixed(2)} p95RasterMs=${p95Raster.toStringAsFixed(2)}';
      stdout.writeln(msg);
      await File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}tradex_profile_metrics.txt',
      ).writeAsString(msg);
    } else {
      stdout.writeln('TRADEX_PROFILE_STRESS_10X frames=0 ticks=$ticks');
    }
    await deps.dispose();
    exit(0);
  });
}
