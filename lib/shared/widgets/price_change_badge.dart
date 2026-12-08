import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/core/utils/percentage_utils.dart';

/// Compact directional change readout with tabular numerals.
///
/// Supports plain inline text or a soft-tinted pill badge ([pill] = true).
class PriceChangeText extends StatelessWidget {
  const PriceChangeText({
    super.key,
    required this.changePaise,
    required this.changeBasisPoints,
    this.showArrow = true,
    this.pill = false,
    this.style,
  });

  final int changePaise;
  final int changeBasisPoints;
  final bool showArrow;
  final bool pill;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = changePaise > 0
        ? colors.positive
        : changePaise < 0
        ? colors.negative
        : colors.textSecondary;
    final bgColor = changePaise > 0
        ? colors.positiveSoft
        : changePaise < 0
        ? colors.negativeSoft
        : colors.elevatedSurface;

    final arrow = !showArrow
        ? ''
        : changePaise > 0
        ? '▲ '
        : changePaise < 0
        ? '▼ '
        : '';

    final absChange = Money(changePaise).format(showSign: true);
    final pct = PercentageUtils.formatBasisPoints(
      changeBasisPoints,
      showSign: true,
    );

    final text = Text(
      '$arrow$absChange ($pct)',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: (style ?? TradeXTypography.numericSmall(color)).copyWith(
        color: color,
      ),
    );

    if (!pill) return text;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: text,
    );
  }
}

/// Sleek simulated-feed indicator badge with live status dot.
class SimulatedFeedBadge extends StatelessWidget {
  const SimulatedFeedBadge({
    super.key,
    this.ticksPerSecond,
  });

  final int? ticksPerSecond;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final suffix = ticksPerSecond != null ? ' • $ticksPerSecond/s' : '';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colors.accent.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: colors.accent.withValues(alpha: 0.45),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'SIMULATED$suffix',
            style: TradeXTypography.label(colors.accent),
          ),
        ],
      ),
    );
  }
}
