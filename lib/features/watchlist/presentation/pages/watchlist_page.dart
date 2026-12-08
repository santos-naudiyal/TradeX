import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:tradex/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:tradex/features/watchlist/presentation/widgets/watchlist_widgets.dart';
import 'package:tradex/shared/widgets/common_states.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({
    super.key,
    required this.onOpenTicket,
    required this.onOpenSearch,
    required this.onOpenSettings,
  });

  final ValueChanged<String> onOpenTicket;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocListener<WatchlistBloc, WatchlistState>(
      listenWhen: (prev, next) =>
          prev.errorMessage != next.errorMessage ||
          prev.statusMessage != next.statusMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.statusMessage;
        if (msg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(msg),
                backgroundColor: state.errorMessage != null
                    ? colors.negative
                    : colors.heroStart,
              ),
            );
          context.read<WatchlistBloc>().add(
            const WatchlistEvent.feedbackCleared(),
          );
        }
      },
      child: Scaffold(
        appBar: TradeXAppBar(
          title: 'Watchlist',
          subtitle: 'Custom Persistent Lists',
          onSearchTap: onOpenSearch,
          onSettingsTap: onOpenSettings,
        ),
        body: BlocBuilder<WatchlistBloc, WatchlistState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.watchlists.isEmpty) {
              return EmptyStateView(
                icon: Icons.bookmark_add_outlined,
                title: 'No watchlists yet',
                message:
                    'Create a watchlist to monitor live prices for your preferred stocks.',
                actionLabel: 'Create Watchlist',
                onAction: () => _showNameDialog(context),
              );
            }

            final active = state.selectedWatchlist!;

            return Column(
              children: [
                // Watchlist selector strip + Create action
                Container(
                  height: 54,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: Border(bottom: BorderSide(color: colors.border)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          scrollDirection: Axis.horizontal,
                          itemCount: state.watchlists.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final wl = state.watchlists[index];
                            final selected = wl.id == active.id;
                            return ChoiceChip(
                              label: Text('${wl.name} (${wl.stockCount})'),
                              selected: selected,
                              onSelected: (_) =>
                                  context.read<WatchlistBloc>().add(
                                    WatchlistEvent.watchlistSelected(wl.id),
                                  ),
                              showCheckmark: false,
                              visualDensity: VisualDensity.compact,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              backgroundColor: colors.background,
                              selectedColor: colors.accent,
                              side: BorderSide(
                                color: selected ? colors.accent : colors.border,
                              ),
                              labelStyle: TradeXTypography.supporting(
                                selected ? Colors.white : colors.textSecondary,
                              ).copyWith(
                                fontWeight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Tooltip(
                          message: 'Create watchlist',
                          child: Material(
                            color: colors.accentSoft,
                            borderRadius: BorderRadius.circular(10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () => _showNameDialog(context),
                              child: SizedBox(
                                width: 34,
                                height: 34,
                                child: Icon(
                                  Icons.add_rounded,
                                  size: 20,
                                  color: colors.accent,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Active watchlist action bar: count pill, add stock button, menu
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colors.elevatedSurface,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${active.stockCount} '
                              '${active.stockCount == 1 ? 'STOCK' : 'STOCKS'}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TradeXTypography.sectionTitle(
                                colors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonalIcon(
                        onPressed: () => _openStockPicker(context, active),
                        icon: const Icon(Icons.add_rounded, size: 17),
                        label: const Text('Add Stock'),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.accentSoft,
                          foregroundColor: colors.accent,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          minimumSize: const Size(0, 34),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          textStyle: TradeXTypography.button(colors.accent),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: colors.border),
                        ),
                        child: PopupMenuButton<String>(
                          tooltip: 'Watchlist actions',
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            Icons.more_horiz_rounded,
                            size: 18,
                            color: colors.textSecondary,
                          ),
                          onSelected: (action) {
                            if (action == 'rename') {
                              _showNameDialog(context, existing: active);
                            } else if (action == 'delete') {
                              _confirmDelete(context, active);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'rename',
                              child: Text('Rename Watchlist'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete Watchlist'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Watchlist stock cards or empty state
                Expanded(
                  child: active.isEmpty
                      ? EmptyStateView(
                          icon: Icons.playlist_add_rounded,
                          title: '${active.name} is empty',
                          message:
                              'Add stocks from the 10-instrument universe to track real-time simulated quotes.',
                          actionLabel: 'Add Stock',
                          onAction: () => _openStockPicker(context, active),
                        )
                      : ReorderableListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                          buildDefaultDragHandles: false,
                          proxyDecorator: (child, index, animation) {
                            return Material(
                              color: Colors.transparent,
                              elevation: 4,
                              borderRadius: BorderRadius.circular(14),
                              child: child,
                            );
                          },
                          itemCount: active.symbols.length,
                          onReorder: (oldIndex, newIndex) {
                            context.read<WatchlistBloc>().add(
                              WatchlistEvent.stocksReordered(
                                watchlistId: active.id,
                                oldIndex: oldIndex,
                                newIndex: newIndex,
                              ),
                            );
                          },
                          itemBuilder: (context, index) {
                            final symbol = active.symbols[index];
                            return Padding(
                              key: ValueKey('wl_${active.id}_$symbol'),
                              padding: const EdgeInsets.only(bottom: 8),
                              child: WatchlistStockRow(
                                symbol: symbol,
                                index: index,
                                onTap: () => onOpenTicket(symbol),
                                onRemove: () => context
                                    .read<WatchlistBloc>()
                                    .add(
                                      WatchlistEvent.stockRemoved(
                                        watchlistId: active.id,
                                        symbol: symbol,
                                      ),
                                    ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _openStockPicker(BuildContext context, WatchlistEntity active) {
    final watchlistBloc = context.read<WatchlistBloc>();
    StockPickerSheet.show(
      context,
      existingSymbols: active.symbols.toSet(),
      onSelectSymbol: (symbol) {
        watchlistBloc.add(
          WatchlistEvent.stockAdded(
            watchlistId: active.id,
            symbol: symbol,
          ),
        );
      },
    );
  }

  Future<void> _showNameDialog(
    BuildContext context, {
    WatchlistEntity? existing,
  }) async {
    final watchlistBloc = context.read<WatchlistBloc>();

    final submittedName = await showDialog<String>(
      context: context,
      builder: (_) => _WatchlistNameDialog(initialName: existing?.name ?? ''),
    );

    if (submittedName != null && submittedName.trim().isNotEmpty) {
      if (existing == null) {
        watchlistBloc.add(WatchlistEvent.watchlistCreated(submittedName));
      } else {
        watchlistBloc.add(
          WatchlistEvent.watchlistRenamed(
            watchlistId: existing.id,
            name: submittedName,
          ),
        );
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WatchlistEntity watchlist,
  ) async {
    final watchlistBloc = context.read<WatchlistBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Watchlist'),
          content: Text(
            'Delete "${watchlist.name}"? Stocks in this list will be removed from the watchlist, while your holdings and orders remain untouched.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: context.colors.negative,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      watchlistBloc.add(WatchlistEvent.watchlistDeleted(watchlist.id));
    }
  }
}

class _WatchlistNameDialog extends StatefulWidget {
  const _WatchlistNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_WatchlistNameDialog> createState() => _WatchlistNameDialogState();
}

class _WatchlistNameDialogState extends State<_WatchlistNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCreate = widget.initialName.isEmpty;
    return AlertDialog(
      title: Text(
        isCreate ? 'New Watchlist' : 'Rename Watchlist',
        style: TradeXTypography.stockSymbol(context.colors.textPrimary),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 32,
        decoration: const InputDecoration(
          hintText: 'e.g. Banking & IT',
          counterText: '',
        ),
        onSubmitted: (val) => Navigator.of(context).pop(val),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(88, 42),
          ),
          child: Text(isCreate ? 'Create' : 'Save'),
        ),
      ],
    );
  }
}
