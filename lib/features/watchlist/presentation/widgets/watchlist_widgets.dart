import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/price_change_badge.dart';
import 'package:tradex/shared/widgets/price_flash_container.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

/// Granular watchlist card keyed strictly by [symbol], never by list index.
class WatchlistStockRow extends StatelessWidget {
  const WatchlistStockRow({
    super.key,
    required this.symbol,
    required this.index,
    required this.onTap,
    required this.onRemove,
  });

  final String symbol;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showAvatar = screenWidth >= 390;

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
              padding: const EdgeInsets.fromLTRB(4, 10, 6, 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  ReorderableDragStartListener(
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 8,
                      ),
                      child: Icon(
                        Icons.drag_indicator_rounded,
                        size: 18,
                        color: colors.textSecondary.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  if (showAvatar) ...[
                    StockAvatarBadge(symbol: quote.symbol, size: 36),
                    const SizedBox(width: 10),
                  ],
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
                  const SizedBox(width: 6),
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
                  IconButton(
                    tooltip: 'Remove $symbol',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 17,
                      color: colors.textSecondary,
                    ),
                    onPressed: onRemove,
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

/// Modal stock picker displaying all 10 supported stocks with search and duplicate prevention.
class StockPickerSheet extends StatefulWidget {
  const StockPickerSheet({
    super.key,
    required this.existingSymbols,
    required this.onSelectSymbol,
  });

  final Set<String> existingSymbols;
  final ValueChanged<String> onSelectSymbol;

  static Future<void> show(
    BuildContext context, {
    required Set<String> existingSymbols,
    required ValueChanged<String> onSelectSymbol,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => StockPickerSheet(
        existingSymbols: existingSymbols,
        onSelectSymbol: onSelectSymbol,
      ),
    );
  }

  @override
  State<StockPickerSheet> createState() => _StockPickerSheetState();
}

class _StockPickerSheetState extends State<StockPickerSheet> {
  final TextEditingController _controller = TextEditingController();
  late Set<String> _addedSymbols;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _addedSymbols = Set<String>.from(widget.existingSymbols);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = StockMaster.search(_query);

    return FractionallySizedBox(
      heightFactor: 0.85,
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
                  'Add Stocks to Watchlist',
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
                    '${items.length} instruments',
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
              hintText: 'Search all 10 supported stocks...',
              onChanged: (val) => setState(() => _query = val),
            ),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.border),
          Expanded(
            child: items.isEmpty
                ? const EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching instrument',
                    message:
                        'Only the 10 supported TradeX stocks can be added.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final stock = items[index];
                      final alreadyAdded = _addedSymbols.contains(stock.symbol);
                      return BlocSelector<MarketBloc, MarketState, StockQuote>(
                        selector: (s) => s.quotes[stock.symbol]!,
                        builder: (context, quote) {
                          return Material(
                            color: alreadyAdded
                                ? colors.elevatedSurface.withValues(alpha: 0.6)
                                : colors.background,
                            borderRadius: BorderRadius.circular(14),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: alreadyAdded
                                  ? null
                                  : () {
                                      setState(
                                        () => _addedSymbols.add(stock.symbol),
                                      );
                                      widget.onSelectSymbol(stock.symbol);
                                    },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: colors.border),
                                ),
                                child: Row(
                                  children: [
                                    StockAvatarBadge(
                                      symbol: stock.symbol,
                                      size: 36,
                                    ),
                                    const SizedBox(width: 11),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            stock.symbol,
                                            style:
                                                TradeXTypography.stockSymbol(
                                                  alreadyAdded
                                                      ? colors.textSecondary
                                                      : colors.textPrimary,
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
                                    const SizedBox(width: 8),
                                    Text(
                                      quote.formattedLtp,
                                      style: TradeXTypography.numericSmall(
                                        colors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    if (alreadyAdded)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.surface,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                            color: colors.border,
                                          ),
                                        ),
                                        child: Text(
                                          'ADDED',
                                          style: TradeXTypography.label(
                                            colors.textSecondary,
                                          ),
                                        ),
                                      )
                                    else
                                      Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: colors.accentSoft,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          Icons.add_rounded,
                                          color: colors.accent,
                                          size: 18,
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
                  ),
          ),
        ],
      ),
    );
  }
}
