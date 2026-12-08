import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/tables/holdings_table.dart';
import 'package:tradex/data/database/tables/orders_table.dart';
import 'package:tradex/data/database/tables/wallet_table.dart';
import 'package:tradex/data/database/tables/watchlist_stocks_table.dart';
import 'package:tradex/data/database/tables/watchlists_table.dart';

part 'app_database.g.dart';

/// Persistent local SQLite database for watchlists, wallet, holdings, and orders.
///
/// Market price ticks are intentionally NOT persisted here.
@DriftDatabase(
  tables: [
    Watchlists,
    WatchlistStocks,
    Wallet,
    Holdings,
    Orders,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({
    QueryExecutor? executor,
    this.initialWalletPaise = AppConstants.defaultInitialWalletPaise,
    this.seedDefaultWatchlist = true,
  }) : super(executor ?? _openDefaultConnection());

  final int initialWalletPaise;
  final bool seedDefaultWatchlist;

  static QueryExecutor _openDefaultConnection() {
    return driftDatabase(name: 'tradex_trading_db');
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _seedInitialState();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _seedInitialState() async {
    final now = DateTime.now().toUtc();
    await into(wallet).insert(
      WalletCompanion.insert(
        id: const Value(1),
        balancePaise: initialWalletPaise,
      ),
    );

    if (seedDefaultWatchlist) {
      final watchlistId = await into(watchlists).insert(
        WatchlistsCompanion.insert(
          name: AppConstants.defaultWatchlistName,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await batch((b) {
        b.insertAll(
          watchlistStocks,
          [
            for (var i = 0;
                i < AppConstants.defaultWatchlistSymbols.length;
                i++)
              WatchlistStocksCompanion.insert(
                watchlistId: watchlistId,
                symbol: AppConstants.defaultWatchlistSymbols[i],
                sortOrder: i,
              ),
          ],
        );
      });
    }
  }
}
