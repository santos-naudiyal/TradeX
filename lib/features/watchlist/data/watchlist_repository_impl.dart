import 'package:drift/drift.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/errors/app_exception.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:tradex/features/watchlist/domain/repositories/watchlist_repository.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  WatchlistRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<WatchlistEntity>> watchAll() {
    // Watch both tables via customSelect so any insert/update/delete/reorder
    // in either watchlists or watchlist_stocks emits a clean assembled snapshot.
    return _db
        .customSelect(
          '''
          SELECT w.id AS w_id, w.name AS w_name, w.created_at AS w_created,
                 w.updated_at AS w_updated, ws.symbol AS ws_symbol,
                 ws.sort_order AS ws_sort
          FROM watchlists w
          LEFT JOIN watchlist_stocks ws ON ws.watchlist_id = w.id
          ORDER BY w.id ASC, ws.sort_order ASC
          ''',
          readsFrom: {_db.watchlists, _db.watchlistStocks},
        )
        .watch()
        .map(_assembleFromRows);
  }

  @override
  Future<List<WatchlistEntity>> getAll() async {
    final rows = await _db
        .customSelect(
          '''
          SELECT w.id AS w_id, w.name AS w_name, w.created_at AS w_created,
                 w.updated_at AS w_updated, ws.symbol AS ws_symbol,
                 ws.sort_order AS ws_sort
          FROM watchlists w
          LEFT JOIN watchlist_stocks ws ON ws.watchlist_id = w.id
          ORDER BY w.id ASC, ws.sort_order ASC
          ''',
          readsFrom: {_db.watchlists, _db.watchlistStocks},
        )
        .get();
    return _assembleFromRows(rows);
  }

  List<WatchlistEntity> _assembleFromRows(List<QueryRow> rows) {
    final grouped = <int, _MutableWatchlist>{};
    for (final row in rows) {
      final id = row.read<int>('w_id');
      final bucket = grouped.putIfAbsent(
        id,
        () => _MutableWatchlist(
          id: id,
          name: row.read<String>('w_name'),
          createdAt: row.read<DateTime>('w_created'),
          updatedAt: row.read<DateTime>('w_updated'),
        ),
      );
      final symbol = row.readNullable<String>('ws_symbol');
      if (symbol != null) {
        bucket.symbols.add(symbol);
      }
    }
    return grouped.values
        .map(
          (b) => WatchlistEntity(
            id: b.id,
            name: b.name,
            symbols: List.unmodifiable(b.symbols),
            createdAt: b.createdAt,
            updatedAt: b.updatedAt,
          ),
        )
        .toList(growable: false);
  }

  String _validateName(String rawName) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) {
      throw const WatchlistException('Watchlist name cannot be empty.');
    }
    if (trimmed.length > AppConstants.maxWatchlistNameLength) {
      throw WatchlistException(
        'Watchlist name must be ${AppConstants.maxWatchlistNameLength} '
        'characters or fewer.',
      );
    }
    return trimmed;
  }

  @override
  Future<WatchlistEntity> createWatchlist(String name) async {
    final cleanName = _validateName(name);
    final now = DateTime.now().toUtc();

    final existing = await (_db.select(_db.watchlists)
          ..where((w) => w.name.lower().equals(cleanName.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      throw WatchlistException('A watchlist named "$cleanName" already exists.');
    }

    try {
      final id = await _db.into(_db.watchlists).insert(
        WatchlistsCompanion.insert(
          name: cleanName,
          createdAt: now,
          updatedAt: now,
        ),
      );
      return WatchlistEntity(
        id: id,
        name: cleanName,
        symbols: const [],
        createdAt: now,
        updatedAt: now,
      );
    } catch (e) {
      throw PersistenceException('Failed to create watchlist: $e');
    }
  }

  @override
  Future<void> renameWatchlist({
    required int watchlistId,
    required String name,
  }) async {
    final cleanName = _validateName(name);
    final duplicate = await (_db.select(_db.watchlists)
          ..where(
            (w) =>
                w.name.lower().equals(cleanName.toLowerCase()) &
                w.id.isNotValue(watchlistId),
          ))
        .getSingleOrNull();
    if (duplicate != null) {
      throw WatchlistException('A watchlist named "$cleanName" already exists.');
    }

    final updatedCount = await (_db.update(_db.watchlists)
          ..where((w) => w.id.equals(watchlistId)))
        .write(
      WatchlistsCompanion(
        name: Value(cleanName),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
    if (updatedCount == 0) {
      throw const WatchlistException('Watchlist no longer exists.');
    }
  }

  @override
  Future<void> deleteWatchlist(int watchlistId) async {
    await (_db.delete(_db.watchlists)
          ..where((w) => w.id.equals(watchlistId)))
        .go();
  }

  @override
  Future<void> addStock({
    required int watchlistId,
    required String symbol,
  }) async {
    final stock = StockMaster.requireBySymbol(symbol);
    await _db.transaction(() async {
      final watchlistExists = await (_db.select(_db.watchlists)
            ..where((w) => w.id.equals(watchlistId)))
          .getSingleOrNull();
      if (watchlistExists == null) {
        throw const WatchlistException('Watchlist not found.');
      }

      final existing = await (_db.select(_db.watchlistStocks)
            ..where(
              (ws) =>
                  ws.watchlistId.equals(watchlistId) &
                  ws.symbol.equals(stock.symbol),
            ))
          .getSingleOrNull();
      if (existing != null) {
        throw DuplicateWatchlistStockException(stock.symbol);
      }

      final currentItems = await (_db.select(_db.watchlistStocks)
            ..where((ws) => ws.watchlistId.equals(watchlistId))
            ..orderBy([(ws) => OrderingTerm.desc(ws.sortOrder)])
            ..limit(1))
          .get();
      final nextOrder =
          currentItems.isEmpty ? 0 : currentItems.first.sortOrder + 1;

      await _db.into(_db.watchlistStocks).insert(
        WatchlistStocksCompanion.insert(
          watchlistId: watchlistId,
          symbol: stock.symbol,
          sortOrder: nextOrder,
        ),
      );

      await (_db.update(_db.watchlists)
            ..where((w) => w.id.equals(watchlistId)))
          .write(WatchlistsCompanion(updatedAt: Value(DateTime.now().toUtc())));
    });
  }

  @override
  Future<void> removeStock({
    required int watchlistId,
    required String symbol,
  }) async {
    final stock = StockMaster.requireBySymbol(symbol);
    await _db.transaction(() async {
      await (_db.delete(_db.watchlistStocks)
            ..where(
              (ws) =>
                  ws.watchlistId.equals(watchlistId) &
                  ws.symbol.equals(stock.symbol),
            ))
          .go();

      final remaining = await (_db.select(_db.watchlistStocks)
            ..where((ws) => ws.watchlistId.equals(watchlistId))
            ..orderBy([(ws) => OrderingTerm.asc(ws.sortOrder)]))
          .get();

      for (var i = 0; i < remaining.length; i++) {
        if (remaining[i].sortOrder != i) {
          await (_db.update(_db.watchlistStocks)
                ..where((ws) => ws.id.equals(remaining[i].id)))
              .write(WatchlistStocksCompanion(sortOrder: Value(i)));
        }
      }

      await (_db.update(_db.watchlists)
            ..where((w) => w.id.equals(watchlistId)))
          .write(WatchlistsCompanion(updatedAt: Value(DateTime.now().toUtc())));
    });
  }

  @override
  Future<void> reorderStocks({
    required int watchlistId,
    required List<String> orderedSymbols,
  }) async {
    await _db.transaction(() async {
      for (var i = 0; i < orderedSymbols.length; i++) {
        final symbol = StockMaster.requireBySymbol(orderedSymbols[i]).symbol;
        await (_db.update(_db.watchlistStocks)
              ..where(
                (ws) =>
                    ws.watchlistId.equals(watchlistId) &
                    ws.symbol.equals(symbol),
              ))
            .write(WatchlistStocksCompanion(sortOrder: Value(i)));
      }
      await (_db.update(_db.watchlists)
            ..where((w) => w.id.equals(watchlistId)))
          .write(WatchlistsCompanion(updatedAt: Value(DateTime.now().toUtc())));
    });
  }
}

class _MutableWatchlist {
  _MutableWatchlist({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> symbols = [];
}
