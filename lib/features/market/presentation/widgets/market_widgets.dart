import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/shared/widgets/live_sparkline.dart';
import 'package:tradex/shared/widgets/price_change_badge.dart';
import 'package:tradex/shared/widgets/price_flash_container.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

/// Sleek simulated-market breadth card with proportional advancers/decliners bar.
class MarketOverviewBanner extends StatelessWidget {
  const MarketOverviewBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<MarketBloc, MarketState>(
      buildWhen: (prev, next) =>
          prev.frequency != next.frequency ||
          prev.advancersCount != next.advancersCount ||
          prev.declinersCount != next.declinersCount,
      builder: (context, state) {
        final adv = state.advancersCount;
        final dec = state.declinersCount;
        final flat = state.unchangedCount;
        final total = (adv + dec + flat).clamp(1, 999);

        return Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: SimulatedFeedBadge(
                        ticksPerSecond: state.frequency.totalTicksPerSecond,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _BreadthStat(
                    label: 'ADV',
                    count: adv,
                    color: colors.positive,
                  ),
                  const SizedBox(width: 10),
                  _BreadthStat(
                    label: 'DEC',
                    count: dec,
                    color: colors.negative,
                  ),
                  const SizedBox(width: 10),
                  _BreadthStat(
                    label: 'FLAT',
                    count: flat,
                    color: colors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: SizedBox(
                  height: 3.5,
                  child: Row(
                    children: [
                      if (adv > 0)
                        Flexible(
                          flex: adv,
                          child: Container(color: colors.positive),
                        ),
                      if (flat > 0)
                        Flexible(
                          flex: flat,
                          child: Container(color: colors.border),
                        ),
                      if (dec > 0)
                        Flexible(
                          flex: dec,
                          child: Container(color: colors.negative),
                        ),
                      if (adv == 0 && dec == 0 && flat == 0)
                        Flexible(
                          flex: total,
                          child: Container(color: colors.border),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BreadthStat extends StatelessWidget {
  const _BreadthStat({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TradeXTypography.label(colors.textSecondary)),
        const SizedBox(width: 4),
        Text(
          '$count',
          style: TradeXTypography.numericSmall(color),
        ),
      ],
    );
  }
}

/// Granular live stock card that rebuilds ONLY when [symbol]'s quote changes.
class MarketStockRow extends StatelessWidget {
  const MarketStockRow({
    super.key,
    required this.symbol,
    required this.onTap,
  });

  final String symbol;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final showSparkline = MediaQuery.sizeOf(context).width >= 375;

    return BlocSelector<MarketBloc, MarketState, StockQuote>(
      selector: (state) => state.quotes[symbol]!,
      builder: (context, quote) {
        return Material(
          color: colors.surface,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  StockAvatarBadge(symbol: quote.symbol, size: 40),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          quote.symbol,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TradeXTypography.stockSymbol(
                            colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          quote.companyName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TradeXTypography.supporting(
                            colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (showSparkline) ...[
                    const SizedBox(width: 8),
                    LiveSparkline(
                      symbol: quote.symbol,
                      openPricePaise: quote.openPricePaise,
                      ltpPaise: quote.ltpPaise,
                      sequence: quote.sequence,
                      isPositive: quote.changePaise > 0,
                      isNeutral: quote.changePaise == 0,
                      width: 44,
                      height: 22,
                    ),
                  ],
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      PriceFlashContainer(
                        sequence: quote.sequence,
                        direction: quote.tickDirection,
                        child: Text(
                          quote.formattedLtp,
                          style: TradeXTypography.numericMedium(
                            colors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      PriceChangeText(
                        changePaise: quote.changePaise,
                        changeBasisPoints: quote.changeBasisPoints,
                        pill: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
