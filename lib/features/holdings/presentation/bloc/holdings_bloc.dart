import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/domain/repositories/holdings_repository.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/domain/repositories/market_repository.dart';

part 'holdings_bloc.freezed.dart';
part 'holdings_event.dart';
part 'holdings_state.dart';

class HoldingsBloc extends Bloc<HoldingsEvent, HoldingsState> {
  HoldingsBloc({
    required HoldingsRepository holdingsRepository,
    required MarketRepository marketRepository,
  }) : _holdingsRepository = holdingsRepository,
       _marketRepository = marketRepository,
       super(const HoldingsState()) {
    on<HoldingsStarted>(_onStarted);
    on<_HoldingsUpdated>(_onHoldingsUpdated);
    on<_HoldingsMarketQuoteUpdated>(_onQuoteUpdated);
    on<HoldingsSortChanged>(_onSortChanged);
  }

  final HoldingsRepository _holdingsRepository;
  final MarketRepository _marketRepository;

  StreamSubscription<List<HoldingEntity>>? _holdingsSubscription;
  StreamSubscription<StockQuote>? _quoteSubscription;
  final Map<String, int> _ltpBySymbol = {};

  Future<void> _onStarted(
    HoldingsStarted event,
    Emitter<HoldingsState> emit,
  ) async {
    await _holdingsSubscription?.cancel();
    await _quoteSubscription?.cancel();

    for (final entry in _marketRepository.currentQuotes.entries) {
      _ltpBySymbol[entry.key] = entry.value.ltpPaise;
    }

    final initialHoldings = await _holdingsRepository.getHoldings();
    _emitRecomputed(
      emit: emit,
      holdings: initialHoldings,
      sortOption: state.sortOption,
    );

    _holdingsSubscription = _holdingsRepository.watchHoldings().listen((list) {
      if (!isClosed) {
        add(HoldingsEvent.holdingsUpdated(list));
      }
    });

    _quoteSubscription = _marketRepository.quoteUpdates.listen((quote) {
      if (!isClosed) {
        _ltpBySymbol[quote.symbol] = quote.ltpPaise;
        if (state.holdingsBySymbol.containsKey(quote.symbol)) {
          add(HoldingsEvent.marketQuoteUpdated(quote));
        }
      }
    });
  }

  void _onHoldingsUpdated(
    _HoldingsUpdated event,
    Emitter<HoldingsState> emit,
  ) {
    _emitRecomputed(
      emit: emit,
      holdings: event.holdings,
      sortOption: state.sortOption,
    );
  }

  void _onQuoteUpdated(
    _HoldingsMarketQuoteUpdated event,
    Emitter<HoldingsState> emit,
  ) {
    _ltpBySymbol[event.quote.symbol] = event.quote.ltpPaise;
    if (!state.holdingsBySymbol.containsKey(event.quote.symbol)) return;
    _emitRecomputed(
      emit: emit,
      holdings: state.holdingsBySymbol.values.toList(growable: false),
      sortOption: state.sortOption,
    );
  }

  void _onSortChanged(
    HoldingsSortChanged event,
    Emitter<HoldingsState> emit,
  ) {
    _emitRecomputed(
      emit: emit,
      holdings: state.holdingsBySymbol.values.toList(growable: false),
      sortOption: event.sortOption,
    );
  }

  void _emitRecomputed({
    required Emitter<HoldingsState> emit,
    required List<HoldingEntity> holdings,
    required HoldingsSortOption sortOption,
  }) {
    if (holdings.isEmpty) {
      emit(
        state.copyWith(
          isLoading: false,
          holdingsBySymbol: const {},
          orderedSymbols: const [],
          summary: PortfolioSummary.empty,
          sortOption: sortOption,
        ),
      );
      return;
    }

    final bySymbol = {for (final h in holdings) h.symbol: h};
    final positions = holdings
        .map(
          (h) => HoldingPosition(
            holding: h,
            ltpPaise:
                _ltpBySymbol[h.symbol] ??
                _marketRepository.getQuote(h.symbol).ltpPaise,
          ),
        )
        .toList(growable: true);

    switch (sortOption) {
      case HoldingsSortOption.pnlDesc:
        positions.sort((a, b) {
          final cmp = b.unrealizedPnlPaise.compareTo(a.unrealizedPnlPaise);
          return cmp != 0 ? cmp : a.symbol.compareTo(b.symbol);
        });
      case HoldingsSortOption.pnlAsc:
        positions.sort((a, b) {
          final cmp = a.unrealizedPnlPaise.compareTo(b.unrealizedPnlPaise);
          return cmp != 0 ? cmp : a.symbol.compareTo(b.symbol);
        });
      case HoldingsSortOption.symbolAsc:
        positions.sort((a, b) => a.symbol.compareTo(b.symbol));
      case HoldingsSortOption.currentValueDesc:
        positions.sort((a, b) {
          final cmp = b.currentValuePaise.compareTo(a.currentValuePaise);
          return cmp != 0 ? cmp : a.symbol.compareTo(b.symbol);
        });
    }

    final nextOrdered = positions
        .map((p) => p.symbol)
        .toList(growable: false);
    final summary = PortfolioSummary.fromPositions(positions);

    emit(
      state.copyWith(
        isLoading: false,
        holdingsBySymbol: Map.unmodifiable(bySymbol),
        orderedSymbols: listEquals(nextOrdered, state.orderedSymbols)
            ? state.orderedSymbols
            : nextOrdered,
        summary: summary,
        sortOption: sortOption,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _holdingsSubscription?.cancel();
    await _quoteSubscription?.cancel();
    return super.close();
  }
}
