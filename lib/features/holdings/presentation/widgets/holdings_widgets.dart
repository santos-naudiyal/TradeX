import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/utils/formatters.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/presentation/bloc/holdings_bloc.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/shared/widgets/price_change_badge.dart';
import 'package:tradex/shared/widgets/price_flash_container.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

/// Obsidian-emerald gradient portfolio hero card matching TradeX's terminal aesthetic.
class PortfolioSummaryHeader extends StatelessWidget {
  const PortfolioSummaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocSelector<HoldingsBloc, HoldingsState, PortfolioSummary>(
      selector: (state) => state.summary,
      builder: (context, summary) {
        final pnlColor = summary.totalUnrealizedPnlPaise > 0
            ? const Color(0xFF34D399)
            : summary.totalUnrealizedPnlPaise < 0
            ? const Color(0xFFFB7185)
            : colors.heroText;

        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colors.heroStart, colors.heroEnd],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: colors.heroBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'CURRENT PORTFOLIO VALUE',
                    style: TradeXTypography.label(colors.heroMuted),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Text(
                      '${summary.holdingsCount} '
                      '${summary.holdingsCount == 1 ? 'POSITION' : 'POSITIONS'}',
                      style: TradeXTypography.label(colors.heroText),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                summary.currentValueMoney.format(),
                style: TradeXTypography.numericHero(colors.heroText),
              ),
              const SizedBox(height: 14),
              Container(
                height: 1,
                color: Colors.white.withValues(alpha: 0.1),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'INVESTED',
                          style: TradeXTypography.label(colors.heroMuted),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          summary.totalInvestedMoney.format(),
                          style: TradeXTypography.numericMedium(
                            colors.heroText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'UNREALIZED P&L',
                          style: TradeXTypography.label(colors.heroMuted),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: pnlColor.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: PriceChangeText(
                            changePaise: summary.totalUnrealizedPnlPaise,
                            changeBasisPoints: summary.totalPnlBasisPoints,
                            showArrow: false,
                            style: TradeXTypography.numericSmall(pnlColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Granular holding card rebuilding strictly when [symbol]'s holding or quote changes.
class HoldingRow extends StatelessWidget {
  const HoldingRow({
    super.key,
    required this.symbol,
    required this.onTap,
  });

  final String symbol;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocSelector<HoldingsBloc, HoldingsState, HoldingEntity?>(
      selector: (s) => s.holdingsBySymbol[symbol],
      builder: (context, holding) {
        if (holding == null) return const SizedBox.shrink();

        return BlocSelector<MarketBloc, MarketState, StockQuote>(
          selector: (s) => s.quotes[symbol]!,
          builder: (context, quote) {
            final position = HoldingPosition(
              holding: holding,
              ltpPaise: quote.ltpPaise,
            );

            return Material(
              color: colors.surface,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: colors.border),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          StockAvatarBadge(symbol: position.symbol, size: 38),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  position.symbol,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TradeXTypography.stockSymbol(
                                    colors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${AppFormatters.formatQuantity(position.quantity)} qty • '
                                  'Avg ${position.averageCostMoney.format()}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TradeXTypography.numericSmall(
                                    colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          PriceChangeText(
                            changePaise: position.unrealizedPnlPaise,
                            changeBasisPoints: position.pnlBasisPoints,
                            showArrow: false,
                            pill: true,
                            style: TradeXTypography.numericSmall(
                              colors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: colors.background,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Val ${position.currentValueMoney.format()}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TradeXTypography.numericSmall(
                                  colors.textSecondary,
                                ),
                              ),
                            ),
                            PriceFlashContainer(
                              sequence: quote.sequence,
                              direction: quote.tickDirection,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1,
                              ),
                              child: Text(
                                'LTP ${quote.formattedLtp}',
                                style: TradeXTypography.numericSmall(
                                  colors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
