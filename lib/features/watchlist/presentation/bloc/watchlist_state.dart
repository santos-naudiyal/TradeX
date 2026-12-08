part of 'watchlist_bloc.dart';

@freezed
abstract class WatchlistState with _$WatchlistState {
  const WatchlistState._();

  const factory WatchlistState({
    @Default(true) bool isLoading,
    @Default(<WatchlistEntity>[]) List<WatchlistEntity> watchlists,
    int? selectedWatchlistId,
    String? errorMessage,
    String? statusMessage,
  }) = _WatchlistState;

  WatchlistEntity? get selectedWatchlist {
    if (watchlists.isEmpty) return null;
    if (selectedWatchlistId == null) return watchlists.first;
    for (final w in watchlists) {
      if (w.id == selectedWatchlistId) return w;
    }
    return watchlists.first;
  }
}
