import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/app/theme/theme_cubit.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/tradex_brand_mark.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: colors.surface,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: colors.border),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          const SectionHeader(
            title: 'Appearance',
            padding: EdgeInsets.fromLTRB(2, 2, 2, 6),
          ),
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, mode) {
              return Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.border),
                ),
                child: Column(
                  children: [
                    _ThemeOptionTile(
                      title: 'Light',
                      subtitle: 'High-contrast daylight terminal',
                      swatchBg: TradeXColors.light.background,
                      swatchAccent: TradeXColors.light.accent,
                      selected: mode == ThemeMode.light,
                      onTap: () => context.read<ThemeCubit>().setThemeMode(
                        ThemeMode.light,
                      ),
                    ),
                    Divider(height: 1, color: colors.border),
                    _ThemeOptionTile(
                      title: 'Dark',
                      subtitle: 'Low-glare obsidian emerald terminal',
                      swatchBg: TradeXColors.dark.background,
                      swatchAccent: TradeXColors.dark.accent,
                      selected: mode == ThemeMode.dark,
                      onTap: () => context.read<ThemeCubit>().setThemeMode(
                        ThemeMode.dark,
                      ),
                    ),
                    Divider(height: 1, color: colors.border),
                    _ThemeOptionTile(
                      title: 'System Default',
                      subtitle: 'Follow device appearance setting',
                      swatchBg: colors.elevatedSurface,
                      swatchAccent: colors.accent,
                      selected: mode == ThemeMode.system,
                      onTap: () => context.read<ThemeCubit>().setThemeMode(
                        ThemeMode.system,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          const SectionHeader(
            title: 'Developer / Simulation Settings',
            padding: EdgeInsets.fromLTRB(2, 2, 2, 6),
          ),
          BlocBuilder<MarketBloc, MarketState>(
            buildWhen: (p, n) =>
                p.frequency != n.frequency || p.totalTicks != n.totalTicks,
            builder: (context, marketState) {
              return Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Market Tick Frequency (Debug Stress Mode)',
                              style: TradeXTypography.stockSymbol(
                                colors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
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
                              '${marketState.totalTicks} ticks',
                              style: TradeXTypography.numericSmall(
                                colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: colors.border),
                    for (var i = 0; i < MarketTickFrequency.values.length; i++) ...[
                      if (i > 0) Divider(height: 1, color: colors.border),
                      Builder(
                        builder: (context) {
                          final freq = MarketTickFrequency.values[i];
                          final selected = marketState.frequency == freq;
                          return ListTile(
                            dense: true,
                            visualDensity: VisualDensity.compact,
                            onTap: () => context.read<MarketBloc>().add(
                              MarketEvent.frequencyChanged(freq),
                            ),
                            title: Text(
                              freq.label,
                              style: TradeXTypography.body(colors.textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              freq.description,
                              style: TradeXTypography.supporting(
                                colors.textSecondary,
                              ),
                            ),
                            trailing: Icon(
                              selected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              color: selected
                                  ? colors.accent
                                  : colors.textSecondary,
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const SectionHeader(
            title: 'About TradeX',
            padding: EdgeInsets.fromLTRB(2, 4, 2, 8),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const TradeXBrandMark(size: 44, glowIntensity: 0.5),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${AppConstants.appName} v${AppConstants.appVersion}',
                            style: TradeXTypography.stockSymbol(
                              colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            AppConstants.appTagline,
                            style: TradeXTypography.body(colors.accent),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'All market quotes are locally simulated in integer paise. '
                  'Watchlists, wallet balance, holdings, and order history persist offline in SQLite.',
                  style: TradeXTypography.supporting(colors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.title,
    required this.subtitle,
    required this.swatchBg,
    required this.swatchAccent,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color swatchBg;
  final Color swatchAccent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      onTap: onTap,
      leading: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: swatchBg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colors.border),
        ),
        child: Center(
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: swatchAccent,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
      title: Text(
        title,
        style: TradeXTypography.body(colors.textPrimary).copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TradeXTypography.supporting(colors.textSecondary),
      ),
      trailing: Icon(
        selected ? Icons.check_circle_rounded : Icons.circle_outlined,
        color: selected ? colors.accent : colors.textSecondary,
        size: 20,
      ),
    );
  }
}
