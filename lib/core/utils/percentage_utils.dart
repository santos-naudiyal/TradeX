/// Integer basis-point percentage utilities to avoid floating-point drift.
///
/// 100 basis points = 1.00%.
/// 1 basis point = 0.01%.
abstract final class PercentageUtils {
  /// Calculates `(deltaPaise / basePaise) * 100` expressed in integer basis points
  /// (100x the percentage value) using BigInt half-up rounding.
  ///
  /// Returns `0` when [basePaise] is zero to protect against division by zero.
  static int calculateBasisPoints({
    required int deltaPaise,
    required int basePaise,
  }) {
    if (basePaise == 0) return 0;

    final isNegative = (deltaPaise < 0) ^ (basePaise < 0);
    final absDelta = BigInt.from(deltaPaise).abs();
    final absBase = BigInt.from(basePaise).abs();

    // Scale by 10,000 so 1.00% = 100 bps, with half-up rounding.
    final scaled = absDelta * BigInt.from(10000);
    final bps = (scaled * BigInt.two + absBase) ~/ (BigInt.two * absBase);
    final result = bps.toInt();
    return isNegative && result != 0 ? -result : result;
  }

  /// Formats integer basis points as a percentage string (e.g., `+2.45%`, `-1.10%`, `0.00%`).
  static String formatBasisPoints(
    int basisPoints, {
    bool showSign = true,
  }) {
    final absBps = basisPoints.abs();
    final whole = absBps ~/ 100;
    final frac = (absBps % 100).toString().padLeft(2, '0');

    final String prefix;
    if (basisPoints < 0) {
      prefix = '-';
    } else if (showSign && basisPoints > 0) {
      prefix = '+';
    } else {
      prefix = '';
    }

    return '$prefix$whole.$frac%';
  }

  /// Convenience helper to compute and format percentage change directly from paise.
  static String formatChangePercent({
    required int deltaPaise,
    required int basePaise,
    bool showSign = true,
  }) {
    final bps = calculateBasisPoints(
      deltaPaise: deltaPaise,
      basePaise: basePaise,
    );
    return formatBasisPoints(bps, showSign: showSign);
  }
}
