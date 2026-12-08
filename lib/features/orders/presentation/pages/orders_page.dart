import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/utils/formatters.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({
    super.key,
    required this.onPlaceOrder,
    required this.onOpenSearch,
    required this.onOpenSettings,
  });

  final VoidCallback onPlaceOrder;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: TradeXAppBar(
        title: 'Orders',
        subtitle: 'Executed Ledger',
        onSearchTap: onOpenSearch,
        onSettingsTap: onOpenSettings,
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null) {
            return ErrorStateView(
              message: state.errorMessage!,
              onRetry: () => context.read<OrdersBloc>().add(
                const OrdersEvent.started(),
              ),
            );
          }
          if (state.orders.isEmpty) {
            return EmptyStateView(
              icon: Icons.receipt_long_outlined,
              title: 'No executed orders',
              message:
                  'Completed Buy and Sell market orders appear here with full execution details.',
              actionLabel: 'Open Trade Ticket',
              onAction: onPlaceOrder,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.orders.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final order = state.orders[index];
              final isBuy = order.side == OrderSide.buy;
              final sideColor = isBuy ? colors.positive : colors.negative;
              final sideBg = isBuy ? colors.positiveSoft : colors.negativeSoft;

              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        StockAvatarBadge(symbol: order.symbol, size: 36),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    order.symbol,
                                    style: TradeXTypography.stockSymbol(
                                      colors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: sideBg,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      order.side.label,
                                      style: TradeXTypography.label(
                                        sideColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${AppFormatters.formatQuantity(order.quantity)} shares @ '
                                '${order.executionPriceMoney.format()}',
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              order.totalValueMoney.format(),
                              style: TradeXTypography.numericMedium(
                                colors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              AppFormatters.formatOrderTimestamp(
                                order.timestamp,
                              ),
                              style: TradeXTypography.supporting(
                                colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Divider(height: 1, color: colors.border),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.verified_outlined,
                          size: 13,
                          color: colors.accent,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            order.reference,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TradeXTypography.label(
                              colors.textSecondary,
                            ),
                          ),
                        ),
                        Text(
                          'FILLED',
                          style: TradeXTypography.label(colors.accent),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
