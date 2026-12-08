import 'package:intl/intl.dart';

/// Immutable monetary value represented strictly in integer paise.
///
/// 1 INR (₹1.00) = 100 paise.
/// Never use floating-point `double` as the source of truth for money.
final class Money implements Comparable<Money> {
  const Money(this.paise);

  const Money.zero() : paise = 0;

  /// Creates [Money] from whole rupees and fractional paise.
  factory Money.fromRupeesAndPaise(int rupees, [int extraPaise = 0]) {
    final sign = rupees < 0 ? -1 : 1;
    final total = rupees.abs() * 100 + extraPaise;
    return Money(sign * total);
  }

  /// Creates [Money] by safely scaling an integer quantity and per-unit paise.
  /// Throws [ArgumentError] if [quantity] is negative when [allowNegative] is false.
  factory Money.fromQuantityAndPrice({
    required int quantity,
    required int unitPricePaise,
    bool allowNegative = false,
  }) {
    if (!allowNegative && quantity < 0) {
      throw ArgumentError.value(quantity, 'quantity', 'Must be non-negative');
    }
    return Money(quantity * unitPricePaise);
  }

  static final NumberFormat _indianCurrencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '',
    decimalDigits: 2,
  );

  static final NumberFormat _indianWholeFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '',
    decimalDigits: 0,
  );

  /// Integer paise value (source of truth).
  final int paise;

  bool get isZero => paise == 0;
  bool get isPositive => paise > 0;
  bool get isNegative => paise < 0;

  Money operator +(Money other) => Money(paise + other.paise);

  Money operator -(Money other) => Money(paise - other.paise);

  Money operator -() => Money(-paise);

  Money multiplyByQuantity(int quantity) => Money(paise * quantity);

  Money abs() => Money(paise.abs());

  bool operator <(Money other) => paise < other.paise;
  bool operator <=(Money other) => paise <= other.paise;
  bool operator >(Money other) => paise > other.paise;
  bool operator >=(Money other) => paise >= other.paise;

  @override
  int compareTo(Money other) => paise.compareTo(other.paise);

  /// Formats monetary value in Indian numbering system (`₹10,00,000.00`).
  ///
  /// Uses integer division and modulo to prevent IEEE-754 rounding drift.
  String format({
    bool showSign = false,
    bool showSymbol = true,
    bool omitZeroDecimals = false,
  }) {
    final absPaise = paise.abs();
    final wholeRupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;

    final String prefix;
    if (paise < 0) {
      prefix = '-';
    } else if (showSign && paise > 0) {
      prefix = '+';
    } else {
      prefix = '';
    }

    final symbol = showSymbol ? '₹' : '';

    if (omitZeroDecimals && remPaise == 0) {
      final wholeStr = _indianWholeFormat.format(wholeRupees).trim();
      return '$prefix$symbol$wholeStr';
    }

    // Format integer rupees via NumberFormat, then append exact two-digit paise.
    final wholeStr = _indianWholeFormat.format(wholeRupees).trim();
    final paiseStr = remPaise.toString().padLeft(2, '0');
    return '$prefix$symbol$wholeStr.$paiseStr';
  }

  /// Formats a plain decimal string without currency symbol or grouping (e.g. `1250.50`).
  String toPlainDecimalString() {
    final sign = paise < 0 ? '-' : '';
    final absPaise = paise.abs();
    final whole = absPaise ~/ 100;
    final rem = (absPaise % 100).toString().padLeft(2, '0');
    return '$sign$whole.$rem';
  }

  /// Formats via intl currency formatter for locale verification if needed.
  String formatIntl() {
    final absVal = paise.abs() / 100.0;
    final formatted = _indianCurrencyFormat.format(absVal).trim();
    if (paise < 0) return '-₹$formatted';
    return '₹$formatted';
  }

  /// Computes updated weighted average cost in paise using BigInt precision.
  ///
  /// Formula:
  ///   `((existingQty * existingAvgCostPaise) + (addedQty * purchasePricePaise)) / totalQty`
  ///
  /// Rounding policy:
  ///   Half-up rounding to the nearest integer paisa (0.5 paisa rounds up).
  static int weightedAverageCostPaise({
    required int existingQuantity,
    required int existingAverageCostPaise,
    required int addedQuantity,
    required int purchasePricePaise,
  }) {
    if (existingQuantity < 0) {
      throw ArgumentError.value(
        existingQuantity,
        'existingQuantity',
        'Cannot be negative',
      );
    }
    if (addedQuantity <= 0) {
      throw ArgumentError.value(
        addedQuantity,
        'addedQuantity',
        'Must be greater than zero',
      );
    }
    if (existingQuantity == 0) {
      return purchasePricePaise;
    }

    final existingTotal =
        BigInt.from(existingQuantity) * BigInt.from(existingAverageCostPaise);
    final addedTotal =
        BigInt.from(addedQuantity) * BigInt.from(purchasePricePaise);
    final totalQuantity = BigInt.from(existingQuantity + addedQuantity);

    final numerator = existingTotal + addedTotal;
    // Half-up division: (2 * numerator + totalQuantity) ~/ (2 * totalQuantity)
    final rounded =
        (numerator * BigInt.two + totalQuantity) ~/ (BigInt.two * totalQuantity);
    return rounded.toInt();
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Money && runtimeType == other.runtimeType && paise == other.paise;

  @override
  int get hashCode => paise.hashCode;

  @override
  String toString() => 'Money(${format()})';
}
