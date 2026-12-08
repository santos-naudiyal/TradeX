import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/features/wallet/presentation/bloc/wallet_cubit.dart';

/// Modern fintech application bar with wallet balance pill, search, and settings.
class TradeXAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TradeXAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.onSearchTap,
    this.onSettingsTap,
    this.extraActions = const [],
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onSearchTap;
  final VoidCallback? onSettingsTap;
  final List<Widget> extraActions;

  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppBar(
      titleSpacing: 16,
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: colors.border),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TradeXTypography.pageTitle(colors.textPrimary),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TradeXTypography.supporting(colors.textSecondary),
            ),
        ],
      ),
      actions: [
        ...extraActions,
        BlocBuilder<WalletCubit, int>(
          builder: (context, balancePaise) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 13),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: colors.elevatedSurface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 13,
                    color: colors.accent,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    Money(balancePaise).format(omitZeroDecimals: true),
                    style: TradeXTypography.numericSmall(colors.textPrimary),
                  ),
                ],
              ),
            );
          },
        ),
        if (onSearchTap != null) ...[
          const SizedBox(width: 6),
          _AppBarIconAction(
            tooltip: 'Search supported stocks',
            icon: Icons.search_rounded,
            onPressed: onSearchTap!,
          ),
        ],
        if (onSettingsTap != null) ...[
          const SizedBox(width: 6),
          _AppBarIconAction(
            tooltip: 'Settings',
            icon: Icons.tune_rounded,
            onPressed: onSettingsTap!,
          ),
        ],
        const SizedBox(width: 12),
      ],
    );
  }
}

class _AppBarIconAction extends StatelessWidget {
  const _AppBarIconAction({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: colors.elevatedSurface,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.border),
              ),
              child: Icon(icon, size: 18, color: colors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}

/// Modern pill-accented five-destination bottom navigation bar.
class TradeXBottomNav extends StatelessWidget {
  const TradeXBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (
      label: 'Market',
      icon: Icons.candlestick_chart_outlined,
      activeIcon: Icons.candlestick_chart_rounded,
    ),
    (
      label: 'Watchlist',
      icon: Icons.bookmark_border_rounded,
      activeIcon: Icons.bookmark_rounded,
    ),
    (
      label: 'Trade',
      icon: Icons.swap_vert_rounded,
      activeIcon: Icons.swap_vert_circle_rounded,
    ),
    (
      label: 'Holdings',
      icon: Icons.pie_chart_outline_rounded,
      activeIcon: Icons.pie_chart_rounded,
    ),
    (
      label: 'Orders',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.border, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final isSelected = index == currentIndex;
              final fg = isSelected ? colors.accent : colors.textSecondary;
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colors.accentSoft
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          isSelected ? item.activeIcon : item.icon,
                          size: 20,
                          color: fg,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TradeXTypography.label(fg).copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
