import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/features/market/domain/entities/market_tick_frequency.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/domain/repositories/market_repository.dart';

part 'market_bloc.freezed.dart';
part 'market_event.dart';
part 'market_state.dart';

/// Centralized market state coordinator consumed across Market, Watchlist,
/// Order Ticket, and Holdings via granular [BlocSelector] bindings.
class MarketBloc extends Bloc<MarketEvent, MarketState> {
  MarketBloc(this._repository)
      : super(
          MarketState(
            quotes: _repository.currentQuotes,
            visibleSymbols: StockMaster.symbols,
            frequency: _repository.frequency,
            searchQuery: '',
            sortOption: MarketSortOption.defaultOrder,
            totalTicks: _repository.totalTicksEmitted,
          ),
        ) {
    on<MarketStarted>(_onStarted);
    on<MarketQuoteUpdated>(_onQuoteUpdated);
    on<MarketSearchChanged>(_onSearchChanged);
    on<MarketSortChanged>(_onSortChanged);
    on<MarketFrequencyChanged>(_onFrequencyChanged);
  }

  final MarketRepository _repository;
  StreamSubscription<StockQuote>? _quoteSubscription;
  StreamSubscription<MarketTickFrequency>? _frequencySubscription;

  Future<void> _onStarted(
    MarketStarted event,
    Emitter<MarketState> emit,
  ) async {
    await _quoteSubscription?.cancel();
    await _frequencySubscription?.cancel();

    _quoteSubscription = _repository.quoteUpdates.listen((quote) {
      if (!isClosed) {
        add(MarketEvent.quoteUpdated(quote));
      }
    });

    _frequencySubscription = _repository.frequencyChanges.listen((freq) {
      if (!isClosed && state.frequency != freq) {
        add(MarketEvent.frequencyChanged(freq));
      }
    });

    _repository.start();
  }

  void _onQuoteUpdated(
    MarketQuoteUpdated event,
    Emitter<MarketState> emit,
  ) {
    final updatedQuotes = Map<String, StockQuote>.from(state.quotes)
      ..[event.quote.symbol] = event.quote;

    final nextVisible = _recomputeVisibleIfDynamic(
      quotes: updatedQuotes,
      currentVisible: state.visibleSymbols,
      searchQuery: state.searchQuery,
      sortOption: state.sortOption,
    );

    emit(
      state.copyWith(
        quotes: updatedQuotes,
        visibleSymbols: nextVisible,
        totalTicks: _repository.totalTicksEmitted,
      ),
    );
  }

  void _onSearchChanged(
    MarketSearchChanged event,
    Emitter<MarketState> emit,
  ) {
    final nextVisible = _computeVisibleSymbols(
      quotes: state.quotes,
      searchQuery: event.query,
      sortOption: state.sortOption,
    );
    emit(
      state.copyWith(
        searchQuery: event.query,
        visibleSymbols: listEquals(nextVisible, state.visibleSymbols)
            ? state.visibleSymbols
            : nextVisible,
      ),
    );
  }

  void _onSortChanged(
    MarketSortChanged event,
    Emitter<MarketState> emit,
  ) {
    final nextVisible = _computeVisibleSymbols(
      quotes: state.quotes,
      searchQuery: state.searchQuery,
      sortOption: event.sortOption,
    );
    emit(
      state.copyWith(
        sortOption: event.sortOption,
        visibleSymbols: listEquals(nextVisible, state.visibleSymbols)
            ? state.visibleSymbols
            : nextVisible,
      ),
    );
  }

  void _onFrequencyChanged(
    MarketFrequencyChanged event,
    Emitter<MarketState> emit,
  ) {
    _repository.setFrequency(event.frequency);
    emit(state.copyWith(frequency: event.frequency));
  }

  List<String> _recomputeVisibleIfDynamic({
    required Map<String, StockQuote> quotes,
    required List<String> currentVisible,
    required String searchQuery,
    required MarketSortOption sortOption,
  }) {
    if (sortOption == MarketSortOption.defaultOrder ||
        sortOption == MarketSortOption.symbolAsc) {
      // Preserve exact list identity so ListView does not rebuild on ticks.
      return currentVisible;
    }
    final next = _computeVisibleSymbols(
      quotes: quotes,
      searchQuery: searchQuery,
      sortOption: sortOption,
    );
    return listEquals(next, currentVisible) ? currentVisible : next;
  }

  List<String> _computeVisibleSymbols({
    required Map<String, StockQuote> quotes,
    required String searchQuery,
    required MarketSortOption sortOption,
  }) {
    final matches = StockMaster.search(searchQuery)
        .map((s) => s.symbol)
        .toList(growable: true);

    switch (sortOption) {
      case MarketSortOption.defaultOrder:
        break;
      case MarketSortOption.symbolAsc:
        matches.sort();
      case MarketSortOption.changeDesc:
        matches.sort((a, b) {
          final qa = quotes[a]!;
          final qb = quotes[b]!;
          final cmp = qb.changeBasisPoints.compareTo(qa.changeBasisPoints);
          return cmp != 0 ? cmp : a.compareTo(b);
        });
      case MarketSortOption.changeAsc:
        matches.sort((a, b) {
          final qa = quotes[a]!;
          final qb = quotes[b]!;
          final cmp = qa.changeBasisPoints.compareTo(qb.changeBasisPoints);
          return cmp != 0 ? cmp : a.compareTo(b);
        });
      case MarketSortOption.priceDesc:
        matches.sort((a, b) {
          final qa = quotes[a]!;
          final qb = quotes[b]!;
          final cmp = qb.ltpPaise.compareTo(qa.ltpPaise);
          return cmp != 0 ? cmp : a.compareTo(b);
        });
    }

    return List.unmodifiable(matches);
  }

  @override
  Future<void> close() async {
    await _quoteSubscription?.cancel();
    await _frequencySubscription?.cancel();
    return super.close();
  }
}
