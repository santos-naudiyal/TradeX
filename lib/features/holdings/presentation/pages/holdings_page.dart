import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/presentation/bloc/holdings_bloc.dart';
import 'package:tradex/features/holdings/presentation/widgets/holdings_widgets.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';

class HoldingsPage extends StatelessWidget {
  const HoldingsPage({
    super.key,
    required this.onOpenTicket,
    required this.onExploreMarket,
    required this.onOpenSearch,
    required this.onOpenSettings,
  });

  final ValueChanged<String> onOpenTicket;
  final VoidCallback onExploreMarket;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: TradeXAppBar(
        title: 'Holdings',
        subtitle: 'Live Portfolio Valuation',
        onSearchTap: onOpenSearch,
        onSettingsTap: onOpenSettings,
      ),
      body: BlocBuilder<HoldingsBloc, HoldingsState>(
        buildWhen: (prev, next) =>
            prev.isLoading != next.isLoading ||
            prev.isEmpty != next.isEmpty ||
            prev.sortOption != next.sortOption ||
            prev.orderedSymbols != next.orderedSymbols,
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.isEmpty) {
            return EmptyStateView(
              icon: Icons.pie_chart_outline_rounded,
              title: 'No holdings yet',
              message:
                  'Execute a simulated Buy order to build your portfolio and track live P&L.',
              actionLabel: 'Explore Market',
              onAction: onExploreMarket,
            );
          }

          return Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 10),
                child: PortfolioSummaryHeader(),
              ),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: HoldingsSortOption.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final option = HoldingsSortOption.values[index];
                    final selected = option == state.sortOption;
                    return ChoiceChip(
                      label: Text(option.label),
                      selected: selected,
                      onSelected: (_) => context.read<HoldingsBloc>().add(
                        HoldingsEvent.sortChanged(option),
                      ),
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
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
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                  itemCount: state.orderedSymbols.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final symbol = state.orderedSymbols[index];
                    return HoldingRow(
                      key: ValueKey('holding_$symbol'),
                      symbol: symbol,
                      onTap: () => onOpenTicket(symbol),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
