part of 'watchlist_bloc.dart';

@freezed
sealed class WatchlistEvent with _$WatchlistEvent {
  const factory WatchlistEvent.started() = WatchlistStarted;
  const factory WatchlistEvent.watchlistsUpdated(
    List<WatchlistEntity> watchlists,
  ) = _WatchlistsUpdated;
  const factory WatchlistEvent.watchlistSelected(int watchlistId) =
      WatchlistSelected;
  const factory WatchlistEvent.watchlistCreated(String name) =
      WatchlistCreated;
  const factory WatchlistEvent.watchlistRenamed({
    required int watchlistId,
    required String name,
  }) = WatchlistRenamed;
  const factory WatchlistEvent.watchlistDeleted(int watchlistId) =
      WatchlistDeleted;
  const factory WatchlistEvent.stockAdded({
    required int watchlistId,
    required String symbol,
  }) = WatchlistStockAdded;
  const factory WatchlistEvent.stockRemoved({
    required int watchlistId,
    required String symbol,
  }) = WatchlistStockRemoved;
  const factory WatchlistEvent.stocksReordered({
    required int watchlistId,
    required int oldIndex,
    required int newIndex,
  }) = WatchlistStocksReordered;
  const factory WatchlistEvent.feedbackCleared() = WatchlistFeedbackCleared;
}
