import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/price_change_badge.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

/// Global search modal limited strictly to TradeX's 10 supported stocks.
class GlobalStockSearchSheet extends StatefulWidget {
  const GlobalStockSearchSheet({
    super.key,
    required this.onStockSelected,
  });

  final ValueChanged<String> onStockSelected;

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<String> onStockSelected,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => GlobalStockSearchSheet(onStockSelected: onStockSelected),
    );
  }

  @override
  State<GlobalStockSearchSheet> createState() => _GlobalStockSearchSheetState();
}

class _GlobalStockSearchSheetState extends State<GlobalStockSearchSheet> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final results = StockMaster.search(_query);

    return FractionallySizedBox(
      heightFactor: 0.84,
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: colors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Text(
                  'Search Supported Stocks',
                  style: TradeXTypography.stockSymbol(colors.textPrimary),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.elevatedSurface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${results.length} of ${StockMaster.stocks.length}',
                    style: TradeXTypography.label(colors.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TradeXSearchField(
              controller: _controller,
              autofocus: true,
              hintText: 'Search by symbol or company name...',
              onChanged: (val) => setState(() => _query = val),
            ),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.border),
          Expanded(
            child: results.isEmpty
                ? const EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching supported stock',
                    message:
                        'TradeX supports the 10 pre-configured NSE instruments only.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final stock = results[index];
                      return BlocSelector<MarketBloc, MarketState, StockQuote>(
                        selector: (s) => s.quotes[stock.symbol]!,
                        builder: (context, quote) {
                          return Material(
                            color: colors.background,
                            borderRadius: BorderRadius.circular(14),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () {
                                Navigator.of(context).pop();
                                widget.onStockSelected(stock.symbol);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 11,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: colors.border),
                                ),
                                child: Row(
                                  children: [
                                    StockAvatarBadge(
                                      symbol: stock.symbol,
                                      size: 38,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            stock.symbol,
                                            style:
                                                TradeXTypography.stockSymbol(
                                                  colors.textPrimary,
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            stock.companyName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                                TradeXTypography.supporting(
                                                  colors.textSecondary,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          quote.formattedLtp,
                                          style:
                                              TradeXTypography.numericMedium(
                                                colors.textPrimary,
                                              ),
                                        ),
                                        const SizedBox(height: 3),
                                        PriceChangeText(
                                          changePaise: quote.changePaise,
                                          changeBasisPoints:
                                              quote.changeBasisPoints,
                                          showArrow: false,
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
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
