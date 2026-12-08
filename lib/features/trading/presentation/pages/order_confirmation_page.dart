import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/utils/formatters.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({
    super.key,
    required this.confirmation,
    required this.onDone,
    required this.onViewOrders,
  });

  final TradeConfirmation confirmation;
  final VoidCallback onDone;
  final VoidCallback onViewOrders;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isBuy = confirmation.side == OrderSide.buy;
    final sideColor = isBuy ? colors.positive : colors.negative;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        automaticallyImplyLeading: false,
        backgroundColor: colors.surface,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: colors.border),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Obsidian receipt hero
              Container(
                padding: const EdgeInsets.all(20),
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: colors.accent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: colors.accent.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 14,
                                color: colors.accent,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'EXECUTED',
                                style: TradeXTypography.label(colors.accent),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: sideColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            confirmation.side.label,
                            style: TradeXTypography.label(sideColor),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        StockAvatarBadge(symbol: confirmation.symbol, size: 42),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                confirmation.symbol,
                                style: TradeXTypography.pageTitle(
                                  colors.heroText,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                confirmation.companyName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TradeXTypography.supporting(
                                  colors.heroMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'TOTAL TRANSACTION VALUE',
                      style: TradeXTypography.label(colors.heroMuted),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      confirmation.totalValueMoney.format(),
                      style: TradeXTypography.numericHero(colors.heroText),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.border),
                ),
                child: Column(
                  children: [
                    _DetailRow(
                      label: 'Order Reference',
                      value: confirmation.reference,
                    ),
                    _DividerRow(color: colors.border),
                    _DetailRow(
                      label: 'Quantity',
                      value:
                          '${AppFormatters.formatQuantity(confirmation.quantity)} shares',
                    ),
                    _DividerRow(color: colors.border),
                    _DetailRow(
                      label: 'Executed Price',
                      value: confirmation.executionPriceMoney.format(),
                    ),
                    _DividerRow(color: colors.border),
                    _DetailRow(
                      label: 'Timestamp',
                      value: AppFormatters.formatOrderTimestamp(
                        confirmation.timestamp,
                      ),
                    ),
                    _DividerRow(color: colors.border),
                    _DetailRow(
                      label: 'Updated Wallet Balance',
                      value: confirmation.updatedWalletBalanceMoney.format(),
                      highlight: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onDone,
                child: const Text('Done'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: onViewOrders,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('View Order History'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Text(
            label,
            style: TradeXTypography.body(colors.textSecondary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: highlight
                  ? TradeXTypography.numericMedium(colors.accent)
                  : TradeXTypography.numericSmall(colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _DividerRow extends StatelessWidget {
  const _DividerRow({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => Divider(height: 1, color: color);
}
