import 'package:drift/drift.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/orders/domain/repositories/orders_repository.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl(this._db);

  final AppDatabase _db;

  OrderEntity _mapRow(Order row) {
    return OrderEntity(
      id: row.id,
      reference: row.reference,
      symbol: row.symbol,
      side: OrderSide.fromString(row.side),
      quantity: row.quantity,
      executionPricePaise: row.executionPricePaise,
      totalValuePaise: row.totalValuePaise,
      timestamp: row.timestamp,
    );
  }

  @override
  Stream<List<OrderEntity>> watchOrders() {
    return (_db.select(_db.orders)
          ..orderBy([
            (o) => OrderingTerm.desc(o.timestamp),
            (o) => OrderingTerm.desc(o.id),
          ]))
        .watch()
        .map((rows) => rows.map(_mapRow).toList(growable: false));
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    final rows = await (_db.select(_db.orders)
          ..orderBy([
            (o) => OrderingTerm.desc(o.timestamp),
            (o) => OrderingTerm.desc(o.id),
          ]))
        .get();
    return rows.map(_mapRow).toList(growable: false);
  }
}
