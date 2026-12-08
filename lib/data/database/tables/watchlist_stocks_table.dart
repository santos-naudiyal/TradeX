import 'package:drift/drift.dart';
import 'package:tradex/data/database/tables/watchlists_table.dart';

/// Ordered stock memberships inside each watchlist.
@TableIndex(name: 'idx_watchlist_stocks_watchlist_id', columns: {#watchlistId})
class WatchlistStocks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get watchlistId => integer().references(
    Watchlists,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get symbol => text().withLength(min: 1, max: 20)();
  IntColumn get sortOrder => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {watchlistId, symbol},
  ];
}
