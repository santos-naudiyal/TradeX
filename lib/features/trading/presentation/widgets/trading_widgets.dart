import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/utils/formatters.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/presentation/bloc/order_ticket_bloc.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

class BuySellSegmentedToggle extends StatelessWidget {
  const BuySellSegmentedToggle({
    super.key,
    required this.selectedSide,
    required this.onChanged,
  });

  final OrderSide selectedSide;
  final ValueChanged<OrderSide> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.elevatedSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          _SegmentButton(
            label: 'BUY',
            selected: selectedSide == OrderSide.buy,
            activeColor: colors.positive,
            onTap: () => onChanged(OrderSide.buy),
          ),
          const SizedBox(width: 4),
          _SegmentButton(
            label: 'SELL',
            selected: selectedSide == OrderSide.sell,
            activeColor: colors.negative,
            onTap: () => onChanged(OrderSide.sell),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: activeColor.withValues(alpha: 0.28),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TradeXTypography.button(
              selected ? Colors.white : colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class QuantityStepperField extends StatelessWidget {
  const QuantityStepperField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onIncrement,
    required this.onDecrement,
    required this.canDecrement,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final bool canDecrement;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        _StepperButton(
          icon: Icons.remove_rounded,
          tooltip: 'Decrease quantity',
          onPressed: canDecrement ? onDecrement : null,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: TradeXTypography.numericLarge(colors.textPrimary),
            decoration: const InputDecoration(
              hintText: '0',
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 13,
              ),
            ),
            onChanged: onChanged,
          ),
        ),
        const SizedBox(width: 10),
        _StepperButton(
          icon: Icons.add_rounded,
          tooltip: 'Increase quantity',
          onPressed: onIncrement,
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      width: 48,
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: onPressed == null
              ? colors.textSecondary.withValues(alpha: 0.35)
              : colors.textPrimary,
        ),
      ),
    );
  }
}

class QuickQuantityPresets extends StatelessWidget {
  const QuickQuantityPresets({
    super.key,
    required this.selectedQuantity,
    required this.onSelect,
  });

  final int? selectedQuantity;
  final ValueChanged<int> onSelect;

  static const _presets = [1, 5, 10, 25, 50];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        for (var i = 0; i < _presets.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: Builder(
              builder: (context) {
                final qty = _presets[i];
                final active = selectedQuantity == qty;
                return InkWell(
                  onTap: () => onSelect(qty),
                  borderRadius: BorderRadius.circular(10),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? colors.accentSoft : colors.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: active ? colors.accent : colors.border,
                      ),
                    ),
                    child: Text(
                      '$qty',
                      style: TradeXTypography.numericSmall(
                        active ? colors.accent : colors.textSecondary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class OrderSummaryPanel extends StatelessWidget {
  const OrderSummaryPanel({
    super.key,
    required this.state,
  });

  final OrderTicketState state;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isBuy = state.side == OrderSide.buy;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        children: [
          _SummaryRow(
            label: 'Estimated Order Value',
            value: state.projectedTotalMoney.format(),
            valueStyle: TradeXTypography.numericLarge(colors.textPrimary),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.border),
          const SizedBox(height: 12),
          _SummaryRow(
            label: 'Available Wallet Balance',
            value: state.walletBalanceMoney.format(),
          ),
          const SizedBox(height: 8),
          if (isBuy)
            _SummaryRow(
              label: 'Remaining Balance (Est.)',
              value: state.remainingBalanceAfterBuyMoney.format(),
              valueColor: state.remainingBalanceAfterBuyPaise < 0
                  ? colors.negative
                  : colors.accent,
            )
          else
            _SummaryRow(
              label: 'Available Holdings',
              value:
                  '${AppFormatters.formatQuantity(state.availableHoldingsQuantity)} shares',
              valueColor: state.availableHoldingsQuantity == 0
                  ? colors.negative
                  : colors.textPrimary,
            ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: colors.elevatedSurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.bolt_rounded,
                  size: 15,
                  color: colors.accent,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Estimated value tracks live LTP. Final execution locks a single LTP snapshot on submit.',
                    style: TradeXTypography.supporting(colors.textSecondary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueStyle,
    this.valueColor,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TradeXTypography.body(colors.textSecondary),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style:
              valueStyle ??
              TradeXTypography.numericMedium(
                valueColor ?? colors.textPrimary,
              ),
        ),
      ],
    );
  }
}

class TicketStockPickerSheet extends StatelessWidget {
  const TicketStockPickerSheet({
    super.key,
    required this.selectedSymbol,
    required this.onSelected,
  });

  final String selectedSymbol;
  final ValueChanged<String> onSelected;

  static Future<void> show(
    BuildContext context, {
    required String selectedSymbol,
    required ValueChanged<String> onSelected,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => TicketStockPickerSheet(
        selectedSymbol: selectedSymbol,
        onSelected: onSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FractionallySizedBox(
      heightFactor: 0.74,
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
                  'Select Instrument',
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
                    '10 supported stocks',
                    style: TradeXTypography.label(colors.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: colors.border),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: StockMaster.stocks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final stock = StockMaster.stocks[index];
                final isSelected = stock.symbol == selectedSymbol;
                return Material(
                  color: isSelected ? colors.accentSoft : colors.background,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.of(context).pop();
                      onSelected(stock.symbol);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected ? colors.accent : colors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          StockAvatarBadge(symbol: stock.symbol, size: 36),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stock.symbol,
                                  style: TradeXTypography.stockSymbol(
                                    colors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  stock.companyName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TradeXTypography.supporting(
                                    colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle_rounded,
                              color: colors.accent,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
