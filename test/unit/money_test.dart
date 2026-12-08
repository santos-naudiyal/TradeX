import 'package:flutter_test/flutter_test.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/core/utils/percentage_utils.dart';

void main() {
  group('Money', () {
    test('arithmetic and comparisons operate in exact integer paise', () {
      final a = Money.fromRupeesAndPaise(1250, 50);
      final b = Money.fromRupeesAndPaise(249, 75);

      expect(a.paise, 125050);
      expect(b.paise, 24975);
      expect((a + b).paise, 150025);
      expect((a - b).paise, 100075);
      expect(a.multiplyByQuantity(3).paise, 375150);
      expect(a > b, isTrue);
      expect(b < a, isTrue);
      expect((-b).abs(), b);
    });

    test('formats Indian numbering system with exact decimal paise', () {
      expect(const Money(100000000).format(), '₹10,00,000.00');
      expect(const Money(125050).format(), '₹1,250.50');
      expect(const Money(125050).format(showSign: true), '+₹1,250.50');
      expect(const Money(-45025).format(), '-₹450.25');
      expect(const Money(0).format(), '₹0.00');
      expect(
        const Money(100000000).format(omitZeroDecimals: true),
        '₹10,00,000',
      );
      expect(const Money(125005).toPlainDecimalString(), '1250.05');
    });

    test('weighted average cost uses exact BigInt half-up rounding', () {
      // First purchase: 10 shares @ ₹100.00 (10000 paise)
      // Second purchase: 20 shares @ ₹130.00 (13000 paise)
      // Expected: (10*10000 + 20*13000) / 30 = 360000 / 30 = 12000 paise (₹120.00)
      final avg1 = Money.weightedAverageCostPaise(
        existingQuantity: 10,
        existingAverageCostPaise: 10000,
        addedQuantity: 20,
        purchasePricePaise: 13000,
      );
      expect(avg1, 12000);

      // Half-up tie case: (1*100 + 1*101) / 2 = 100.5 -> 101 paise
      final avgTie = Money.weightedAverageCostPaise(
        existingQuantity: 1,
        existingAverageCostPaise: 100,
        addedQuantity: 1,
        purchasePricePaise: 101,
      );
      expect(avgTie, 101);

      // Fractional rounding down: (2*100 + 1*101) / 3 = 100.333 -> 100 paise
      final avgDown = Money.weightedAverageCostPaise(
        existingQuantity: 2,
        existingAverageCostPaise: 100,
        addedQuantity: 1,
        purchasePricePaise: 101,
      );
      expect(avgDown, 100);
    });
  });

  group('PercentageUtils', () {
    test('handles zero base safely without division by zero', () {
      expect(
        PercentageUtils.calculateBasisPoints(deltaPaise: 500, basePaise: 0),
        0,
      );
      expect(
        PercentageUtils.formatChangePercent(deltaPaise: 500, basePaise: 0),
        '0.00%',
      );
    });

    test('computes basis points accurately for positive and negative moves', () {
      // +250 / 10000 = +2.50% = +250 bps
      expect(
        PercentageUtils.calculateBasisPoints(
          deltaPaise: 250,
          basePaise: 10000,
        ),
        250,
      );
      expect(PercentageUtils.formatBasisPoints(250), '+2.50%');
      expect(PercentageUtils.formatBasisPoints(-125), '-1.25%');
    });
  });
}
