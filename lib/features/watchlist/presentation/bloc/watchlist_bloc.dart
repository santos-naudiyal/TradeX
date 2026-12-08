import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/errors/app_exception.dart';
import 'package:tradex/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:tradex/features/watchlist/domain/repositories/watchlist_repository.dart';

part 'watchlist_bloc.freezed.dart';
part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc(this._repository) : super(const WatchlistState()) {
    on<WatchlistStarted>(_onStarted);
    on<_WatchlistsUpdated>(_onWatchlistsUpdated);
    on<WatchlistSelected>(_onSelected);
    on<WatchlistCreated>(_onCreated);
    on<WatchlistRenamed>(_onRenamed);
    on<WatchlistDeleted>(_onDeleted);
    on<WatchlistStockAdded>(_onStockAdded);
    on<WatchlistStockRemoved>(_onStockRemoved);
    on<WatchlistStocksReordered>(_onStocksReordered);
    on<WatchlistFeedbackCleared>(_onFeedbackCleared);
  }

  final WatchlistRepository _repository;
  StreamSubscription<List<WatchlistEntity>>? _subscription;

  Future<void> _onStarted(
    WatchlistStarted event,
    Emitter<WatchlistState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = _repository.watchAll().listen(
      (items) {
        if (!isClosed) {
          add(WatchlistEvent.watchlistsUpdated(items));
        }
      },
      onError: (Object err) {
        if (!isClosed) {
          // Keep existing items visible while surfacing readable error.
          add(const WatchlistEvent.watchlistsUpdated([]));
        }
      },
    );
  }

  void _onWatchlistsUpdated(
    _WatchlistsUpdated event,
    Emitter<WatchlistState> emit,
  ) {
    final lists = event.watchlists;
    final currentSelected = state.selectedWatchlistId;
    final hasSelected =
        currentSelected != null && lists.any((w) => w.id == currentSelected);
    final nextSelected =
        hasSelected ? currentSelected : (lists.isNotEmpty ? lists.first.id : null);

    emit(
      state.copyWith(
        isLoading: false,
        watchlists: lists,
        selectedWatchlistId: nextSelected,
      ),
    );
  }

  void _onSelected(
    WatchlistSelected event,
    Emitter<WatchlistState> emit,
  ) {
    emit(
      state.copyWith(
        selectedWatchlistId: event.watchlistId,
        errorMessage: null,
        statusMessage: null,
      ),
    );
  }

  Future<void> _onCreated(
    WatchlistCreated event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      final created = await _repository.createWatchlist(event.name);
      final alreadyPresent = state.watchlists.any((w) => w.id == created.id);
      final nextLists = alreadyPresent
          ? state.watchlists
          : List<WatchlistEntity>.unmodifiable([...state.watchlists, created]);
      emit(
        state.copyWith(
          isLoading: false,
          watchlists: nextLists,
          selectedWatchlistId: created.id,
          errorMessage: null,
          statusMessage: 'Created "${created.name}".',
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, statusMessage: null));
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Unable to create watchlist. Please try again.',
          statusMessage: null,
        ),
      );
    }
  }

  Future<void> _onRenamed(
    WatchlistRenamed event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await _repository.renameWatchlist(
        watchlistId: event.watchlistId,
        name: event.name,
      );
      emit(
        state.copyWith(
          errorMessage: null,
          statusMessage: 'Watchlist renamed.',
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, statusMessage: null));
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Unable to rename watchlist. Please try again.',
          statusMessage: null,
        ),
      );
    }
  }

  Future<void> _onDeleted(
    WatchlistDeleted event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await _repository.deleteWatchlist(event.watchlistId);
      emit(
        state.copyWith(
          errorMessage: null,
          statusMessage: 'Watchlist deleted.',
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, statusMessage: null));
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Unable to delete watchlist. Please try again.',
          statusMessage: null,
        ),
      );
    }
  }

  Future<void> _onStockAdded(
    WatchlistStockAdded event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await _repository.addStock(
        watchlistId: event.watchlistId,
        symbol: event.symbol,
      );
      emit(
        state.copyWith(
          errorMessage: null,
          statusMessage: '${event.symbol} added to watchlist.',
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, statusMessage: null));
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Unable to add stock to watchlist.',
          statusMessage: null,
        ),
      );
    }
  }

  Future<void> _onStockRemoved(
    WatchlistStockRemoved event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      await _repository.removeStock(
        watchlistId: event.watchlistId,
        symbol: event.symbol,
      );
      emit(
        state.copyWith(
          errorMessage: null,
          statusMessage: '${event.symbol} removed.',
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, statusMessage: null));
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Unable to remove stock.',
          statusMessage: null,
        ),
      );
    }
  }

  Future<void> _onStocksReordered(
    WatchlistStocksReordered event,
    Emitter<WatchlistState> emit,
  ) async {
    final target = state.watchlists.where((w) => w.id == event.watchlistId).firstOrNull;
    if (target == null) return;

    final mutable = List<String>.from(target.symbols);
    var newIdx = event.newIndex;
    if (newIdx > event.oldIndex) {
      newIdx -= 1;
    }
    if (event.oldIndex < 0 ||
        event.oldIndex >= mutable.length ||
        newIdx < 0 ||
        newIdx >= mutable.length) {
      return;
    }

    final moved = mutable.removeAt(event.oldIndex);
    mutable.insert(newIdx, moved);

    // Optimistic update for zero-jitter drag-and-drop.
    final updatedWatchlists = state.watchlists
        .map(
          (w) => w.id == event.watchlistId
              ? w.copyWith(symbols: List.unmodifiable(mutable))
              : w,
        )
        .toList(growable: false);
    emit(state.copyWith(watchlists: updatedWatchlists, errorMessage: null));

    try {
      await _repository.reorderStocks(
        watchlistId: event.watchlistId,
        orderedSymbols: mutable,
      );
    } catch (_) {
      emit(
        state.copyWith(
          errorMessage: 'Failed to save new watchlist order.',
        ),
      );
    }
  }

  void _onFeedbackCleared(
    WatchlistFeedbackCleared event,
    Emitter<WatchlistState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, statusMessage: null));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
