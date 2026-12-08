/// Configurable market simulation update frequency.
enum MarketTickFrequency {
  normal(
    label: 'Normal',
    description: '1 tick/sec per stock (10 ticks/sec total)',
    interval: Duration(milliseconds: 100),
    stocksPerTimerTick: 1,
    ticksPerSecondPerStock: 1,
    totalTicksPerSecond: 10,
  ),
  stress5x(
    label: 'Stress 5x',
    description: '5 ticks/sec per stock (50 ticks/sec total)',
    interval: Duration(milliseconds: 20),
    stocksPerTimerTick: 1,
    ticksPerSecondPerStock: 5,
    totalTicksPerSecond: 50,
  ),
  stress10x(
    label: 'Stress 10x',
    description: '10 ticks/sec per stock (100 ticks/sec total)',
    interval: Duration(milliseconds: 20),
    stocksPerTimerTick: 2,
    ticksPerSecondPerStock: 10,
    totalTicksPerSecond: 100,
  );

  const MarketTickFrequency({
    required this.label,
    required this.description,
    required this.interval,
    required this.stocksPerTimerTick,
    required this.ticksPerSecondPerStock,
    required this.totalTicksPerSecond,
  });

  final String label;
  final String description;
  final Duration interval;
  final int stocksPerTimerTick;
  final int ticksPerSecondPerStock;
  final int totalTicksPerSecond;
}
