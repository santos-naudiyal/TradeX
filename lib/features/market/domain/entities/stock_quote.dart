import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/core/utils/percentage_utils.dart';

part 'stock_quote.freezed.dart';

/// Direction of a price movement.
enum PriceDirection { up, down, unchanged }

/// Immutable live quote snapshot for a single stock, keyed by symbol.
///
/// All monetary fields are stored strictly in integer paise.
@freezed
abstract class StockQuote with _$StockQuote {
  const StockQuote._();

  const factory StockQuote({
    required String symbol,
    required String companyName,
    required int openPricePaise,
    required int previousPricePaise,
    required int ltpPaise,
    required int changePaise,
    required int changeBasisPoints,
    required PriceDirection tickDirection,
    required PriceDirection dayDirection,
    required int sequence,
    required DateTime updatedAt,
  }) = _StockQuote;

  Money get ltpMoney => Money(ltpPaise);
  Money get openPriceMoney => Money(openPricePaise);
  Money get changeMoney => Money(changePaise);

  String get formattedLtp => ltpMoney.format();
  String get formattedChange => changeMoney.format(showSign: true);
  String get formattedChangePercent =>
      PercentageUtils.formatBasisPoints(changeBasisPoints, showSign: true);
}
