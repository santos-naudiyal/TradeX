import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/features/market/presentation/widgets/market_widgets.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';

class MarketPage extends StatefulWidget {
  const MarketPage({
    super.key,
    required this.onOpenTicket,
    required this.onOpenSearch,
    required this.onOpenSettings,
  });

  final ValueChanged<String> onOpenTicket;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSettings;

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: TradeXAppBar(
        title: 'Market',
        subtitle: '10 NSE Equities • Live Desk',
        onSearchTap: widget.onOpenSearch,
        onSettingsTap: widget.onOpenSettings,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: MarketOverviewBanner(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: TradeXSearchField(
              controller: _searchController,
              hintText: 'Filter 10 supported stocks...',
              onChanged: (q) => context.read<MarketBloc>().add(
                MarketEvent.searchChanged(q),
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: BlocSelector<MarketBloc, MarketState, MarketSortOption>(
              selector: (s) => s.sortOption,
              builder: (context, activeSort) {
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: MarketSortOption.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final option = MarketSortOption.values[index];
                    final selected = option == activeSort;
                    return ChoiceChip(
                      label: Text(option.label),
                      selected: selected,
                      onSelected: (_) => context.read<MarketBloc>().add(
                        MarketEvent.sortChanged(option),
                      ),
                      visualDensity: VisualDensity.compact,
                      showCheckmark: false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: colors.surface,
                      selectedColor: colors.accent,
                      side: BorderSide(
                        color: selected ? colors.accent : colors.border,
                      ),
                      labelStyle: TradeXTypography.supporting(
                        selected ? Colors.white : colors.textSecondary,
                      ).copyWith(
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: BlocSelector<MarketBloc, MarketState, List<String>>(
              selector: (s) => s.visibleSymbols,
              builder: (context, symbols) {
                if (symbols.isEmpty) {
                  return const EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching stocks',
                    message:
                        'Try another symbol or clear the filter to view all 10 supported stocks.',
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                  itemCount: symbols.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final symbol = symbols[index];
                    return MarketStockRow(
                      key: ValueKey('market_row_$symbol'),
                      symbol: symbol,
                      onTap: () => widget.onOpenTicket(symbol),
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
