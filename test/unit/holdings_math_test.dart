import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';

void main() {
  group('Holdings calculations & PortfolioSummary', () {
    test('computes individual P&L and aggregate portfolio totals accurately', () {
      const h1 = HoldingEntity(
        symbol: 'RELIANCE',
        quantity: 10,
        averageCostPaise: 290000, // ₹2,900.00
      );
      const h2 = HoldingEntity(
        symbol: 'TCS',
        quantity: 5,
        averageCostPaise: 420000, // ₹4,200.00
      );

      final p1 = HoldingPosition(holding: h1, ltpPaise: 300000); // +₹100 * 10 = +₹1,000
      final p2 = HoldingPosition(holding: h2, ltpPaise: 410000); // -₹100 * 5 = -₹500

      expect(p1.investedValuePaise, 2900000);
      expect(p1.currentValuePaise, 3000000);
      expect(p1.unrealizedPnlPaise, 100000);

      expect(p2.investedValuePaise, 2100000);
      expect(p2.currentValuePaise, 2050000);
      expect(p2.unrealizedPnlPaise, -50000);

      final summary = PortfolioSummary.fromPositions([p1, p2]);
      expect(summary.totalInvestedPaise, 2900000 + 2100000);
      expect(summary.currentValuePaise, 3000000 + 2050000);
      expect(summary.totalUnrealizedPnlPaise, 100000 - 50000);
      expect(summary.holdingsCount, 2);
      // 50000 / 5000000 = 1.00% = 100 bps
      expect(summary.totalPnlBasisPoints, 100);
      expect(summary.formattedTotalPnlPercent, '+1.00%');
    });
  });
}
