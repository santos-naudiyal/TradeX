import 'package:tradex/features/watchlist/domain/entities/watchlist_entity.dart';

/// Persistence contract for user-managed watchlists and ordered stock lists.
abstract interface class WatchlistRepository {
  Stream<List<WatchlistEntity>> watchAll();
  Future<List<WatchlistEntity>> getAll();
  Future<WatchlistEntity> createWatchlist(String name);
  Future<void> renameWatchlist({required int watchlistId, required String name});
  Future<void> deleteWatchlist(int watchlistId);
  Future<void> addStock({required int watchlistId, required String symbol});
  Future<void> removeStock({required int watchlistId, required String symbol});
  Future<void> reorderStocks({
    required int watchlistId,
    required List<String> orderedSymbols,
  });
}
