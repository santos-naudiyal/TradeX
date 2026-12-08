import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/core/utils/percentage_utils.dart';

part 'holding_entity.freezed.dart';

/// Persisted equity holding record (free of transient market price).
@freezed
abstract class HoldingEntity with _$HoldingEntity {
  const HoldingEntity._();

  const factory HoldingEntity({
    required String symbol,
    required int quantity,
    required int averageCostPaise,
  }) = _HoldingEntity;

  int get investedValuePaise => averageCostPaise * quantity;
  Money get averageCostMoney => Money(averageCostPaise);
  Money get investedValueMoney => Money(investedValuePaise);
}

/// Live valuation of a holding against current market LTP.
final class HoldingPosition {
  HoldingPosition({
    required this.holding,
    required this.ltpPaise,
  }) : companyName =
            StockMaster.findBySymbol(holding.symbol)?.companyName ??
            holding.symbol;

  final HoldingEntity holding;
  final String companyName;
  final int ltpPaise;

  String get symbol => holding.symbol;
  int get quantity => holding.quantity;
  int get averageCostPaise => holding.averageCostPaise;

  int get investedValuePaise => holding.investedValuePaise;
  int get currentValuePaise => ltpPaise * quantity;
  int get unrealizedPnlPaise => (ltpPaise - averageCostPaise) * quantity;

  int get pnlBasisPoints => PercentageUtils.calculateBasisPoints(
    deltaPaise: unrealizedPnlPaise,
    basePaise: investedValuePaise,
  );

  Money get averageCostMoney => Money(averageCostPaise);
  Money get ltpMoney => Money(ltpPaise);
  Money get investedValueMoney => Money(investedValuePaise);
  Money get currentValueMoney => Money(currentValuePaise);
  Money get unrealizedPnlMoney => Money(unrealizedPnlPaise);

  String get formattedPnlPercent =>
      PercentageUtils.formatBasisPoints(pnlBasisPoints, showSign: true);
}

/// Aggregate portfolio totals derived strictly from active holdings.
final class PortfolioSummary {
  const PortfolioSummary({
    required this.totalInvestedPaise,
    required this.currentValuePaise,
    required this.totalUnrealizedPnlPaise,
    required this.totalPnlBasisPoints,
    required this.holdingsCount,
  });

  static const empty = PortfolioSummary(
    totalInvestedPaise: 0,
    currentValuePaise: 0,
    totalUnrealizedPnlPaise: 0,
    totalPnlBasisPoints: 0,
    holdingsCount: 0,
  );

  factory PortfolioSummary.fromPositions(List<HoldingPosition> positions) {
    if (positions.isEmpty) return empty;
    var totalInvested = 0;
    var currentValue = 0;
    var totalPnl = 0;
    for (final p in positions) {
      totalInvested += p.investedValuePaise;
      currentValue += p.currentValuePaise;
      totalPnl += p.unrealizedPnlPaise;
    }
    return PortfolioSummary(
      totalInvestedPaise: totalInvested,
      currentValuePaise: currentValue,
      totalUnrealizedPnlPaise: totalPnl,
      totalPnlBasisPoints: PercentageUtils.calculateBasisPoints(
        deltaPaise: totalPnl,
        basePaise: totalInvested,
      ),
      holdingsCount: positions.length,
    );
  }

  final int totalInvestedPaise;
  final int currentValuePaise;
  final int totalUnrealizedPnlPaise;
  final int totalPnlBasisPoints;
  final int holdingsCount;

  Money get totalInvestedMoney => Money(totalInvestedPaise);
  Money get currentValueMoney => Money(currentValuePaise);
  Money get totalUnrealizedPnlMoney => Money(totalUnrealizedPnlPaise);
  String get formattedTotalPnlPercent =>
      PercentageUtils.formatBasisPoints(totalPnlBasisPoints, showSign: true);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PortfolioSummary &&
          runtimeType == other.runtimeType &&
          totalInvestedPaise == other.totalInvestedPaise &&
          currentValuePaise == other.currentValuePaise &&
          totalUnrealizedPnlPaise == other.totalUnrealizedPnlPaise &&
          totalPnlBasisPoints == other.totalPnlBasisPoints &&
          holdingsCount == other.holdingsCount;

  @override
  int get hashCode => Object.hash(
    totalInvestedPaise,
    currentValuePaise,
    totalUnrealizedPnlPaise,
    totalPnlBasisPoints,
    holdingsCount,
  );
}

enum HoldingsSortOption {
  pnlDesc('P&L High–Low'),
  pnlAsc('P&L Low–High'),
  symbolAsc('Symbol A–Z'),
  currentValueDesc('Current Value');

  const HoldingsSortOption(this.label);
  final String label;
}
