import 'package:drift/drift.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/domain/repositories/holdings_repository.dart';

class HoldingsRepositoryImpl implements HoldingsRepository {
  HoldingsRepositoryImpl(this._db);

  final AppDatabase _db;

  HoldingEntity _mapRow(Holding row) {
    return HoldingEntity(
      symbol: row.symbol,
      quantity: row.quantity,
      averageCostPaise: row.averageCostPaise,
    );
  }

  @override
  Stream<List<HoldingEntity>> watchHoldings() {
    return (_db.select(_db.holdings)
          ..orderBy([(h) => OrderingTerm.asc(h.symbol)]))
        .watch()
        .map((rows) => rows.map(_mapRow).toList(growable: false));
  }

  @override
  Future<List<HoldingEntity>> getHoldings() async {
    final rows = await (_db.select(_db.holdings)
          ..orderBy([(h) => OrderingTerm.asc(h.symbol)]))
        .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<HoldingEntity?> getHoldingBySymbol(String symbol) async {
    final normalized = symbol.trim().toUpperCase();
    final row = await (_db.select(_db.holdings)
          ..where((h) => h.symbol.equals(normalized)))
        .getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }
}
