import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/features/trading/presentation/bloc/order_ticket_bloc.dart';
import 'package:tradex/features/trading/presentation/widgets/trading_widgets.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';
import 'package:tradex/shared/widgets/price_change_badge.dart';
import 'package:tradex/shared/widgets/price_flash_container.dart';
import 'package:tradex/shared/widgets/stock_avatar_badge.dart';

class OrderTicketPage extends StatefulWidget {
  const OrderTicketPage({
    super.key,
    required this.onOrderConfirmed,
    this.isStandaloneRoute = false,
    this.onOpenSearch,
    this.onOpenSettings,
  });

  final ValueChanged<TradeConfirmation> onOrderConfirmed;
  final bool isStandaloneRoute;
  final VoidCallback? onOpenSearch;
  final VoidCallback? onOpenSettings;

  @override
  State<OrderTicketPage> createState() => _OrderTicketPageState();
}

class _OrderTicketPageState extends State<OrderTicketPage> {
  late final TextEditingController _qtyController;

  @override
  void initState() {
    super.initState();
    final initialQty = context.read<OrderTicketBloc>().state.quantityInput;
    _qtyController = TextEditingController(text: initialQty);
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocConsumer<OrderTicketBloc, OrderTicketState>(
      listenWhen: (prev, next) =>
          prev.quantityInput != next.quantityInput ||
          prev.confirmation != next.confirmation,
      listener: (context, state) {
        if (_qtyController.text != state.quantityInput) {
          _qtyController.value = TextEditingValue(
            text: state.quantityInput,
            selection: TextSelection.collapsed(
              offset: state.quantityInput.length,
            ),
          );
        }
        final confirmation = state.confirmation;
        if (confirmation != null) {
          FocusManager.instance.primaryFocus?.unfocus();
          context.read<OrderTicketBloc>().add(
            const OrderTicketEvent.confirmationConsumed(),
          );
          widget.onOrderConfirmed(confirmation);
        }
      },
      builder: (context, state) {
        final quote = state.quote;
        final isBuy = state.side == OrderSide.buy;
        final actionColor = isBuy ? colors.positive : colors.negative;
        final errorText = state.validationError ?? state.submissionError;

        return Scaffold(
          appBar: widget.isStandaloneRoute
              ? AppBar(
                  title: Text('Order Ticket • ${quote.symbol}'),
                  backgroundColor: colors.surface,
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(1),
                    child: Divider(height: 1, color: colors.border),
                  ),
                )
              : TradeXAppBar(
                  title: 'Trade',
                  subtitle: 'Simulated Market Order',
                  onSearchTap: widget.onOpenSearch,
                  onSettingsTap: widget.onOpenSettings,
                ),
          body: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Instrument quote selector hero card
                  Material(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: () => TicketStockPickerSheet.show(
                        context,
                        selectedSymbol: quote.symbol,
                        onSelected: (sym) => context.read<OrderTicketBloc>().add(
                          OrderTicketEvent.symbolChanged(sym),
                        ),
                      ),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: colors.border),
                        ),
                        child: Row(
                          children: [
                            if (MediaQuery.sizeOf(context).width >= 380) ...[
                              StockAvatarBadge(symbol: quote.symbol, size: 42),
                              const SizedBox(width: 12),
                            ],
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          quote.symbol,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TradeXTypography.pageTitle(
                                            colors.textPrimary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          color: colors.elevatedSurface,
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          size: 16,
                                          color: colors.textSecondary,
                                        ),
                                      ),
                                    ],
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
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                PriceFlashContainer(
                                  sequence: quote.sequence,
                                  direction: quote.tickDirection,
                                  child: Text(
                                    quote.formattedLtp,
                                    style: TradeXTypography.numericLarge(
                                      colors.textPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                PriceChangeText(
                                  changePaise: quote.changePaise,
                                  changeBasisPoints: quote.changeBasisPoints,
                                  pill: true,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Buy / Sell toggle
                  BuySellSegmentedToggle(
                    selectedSide: state.side,
                    onChanged: (side) => context.read<OrderTicketBloc>().add(
                      OrderTicketEvent.sideChanged(side),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Quantity input card
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(
                              'QUANTITY (SHARES)',
                              style: TradeXTypography.sectionTitle(
                                colors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Market Order • Integer Only',
                                textAlign: TextAlign.end,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TradeXTypography.supporting(
                                  colors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        QuantityStepperField(
                          controller: _qtyController,
                          canDecrement: (state.parsedQuantity ?? 0) > 1,
                          onChanged: (val) =>
                              context.read<OrderTicketBloc>().add(
                                OrderTicketEvent.quantityChanged(val),
                              ),
                          onIncrement: () =>
                              context.read<OrderTicketBloc>().add(
                                const OrderTicketEvent.quantityIncremented(),
                              ),
                          onDecrement: () =>
                              context.read<OrderTicketBloc>().add(
                                const OrderTicketEvent.quantityDecremented(),
                              ),
                        ),
                        const SizedBox(height: 10),
                        QuickQuantityPresets(
                          selectedQuantity: state.parsedQuantity,
                          onSelect: (qty) =>
                              context.read<OrderTicketBloc>().add(
                                OrderTicketEvent.quantityChanged(qty.toString()),
                              ),
                        ),
                        if (errorText != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: colors.negativeSoft,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: colors.negative.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  size: 16,
                                  color: colors.negative,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    errorText,
                                    style: TradeXTypography.supporting(
                                      colors.negative,
                                    ).copyWith(fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Order Summary Panel
                  OrderSummaryPanel(state: state),

                  const SizedBox(height: 18),

                  // Primary Execution Button
                  ElevatedButton(
                    onPressed: state.canSubmit
                        ? () => context.read<OrderTicketBloc>().add(
                            const OrderTicketEvent.submitted(),
                          )
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: actionColor,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: colors.border,
                      disabledForegroundColor: colors.textSecondary,
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: state.isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            isBuy
                                ? 'Place Buy Order • ${quote.symbol}'
                                : 'Place Sell Order • ${quote.symbol}',
                          ),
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
