// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Executed order ledger sorted newest-first by timestamp.
@TableIndex(name: 'idx_orders_timestamp', columns: {#timestamp})
class Orders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get reference => text().withLength(min: 1, max: 40).unique()();
  TextColumn get symbol => text().withLength(min: 1, max: 20)();
  TextColumn get side => text().withLength(min: 3, max: 4)();
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  IntColumn get executionPricePaise =>
      integer().check(executionPricePaise.isBiggerThanValue(0))();
  IntColumn get totalValuePaise =>
      integer().check(totalValuePaise.isBiggerThanValue(0))();
  DateTimeColumn get timestamp => dateTime()();
}
