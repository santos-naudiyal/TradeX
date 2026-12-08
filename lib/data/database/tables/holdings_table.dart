// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Open equity holdings keyed by stock symbol.
class Holdings extends Table {
  TextColumn get symbol => text().withLength(min: 1, max: 20)();
  IntColumn get quantity => integer().check(quantity.isBiggerThanValue(0))();
  IntColumn get averageCostPaise =>
      integer().check(averageCostPaise.isBiggerOrEqualValue(0))();

  @override
  Set<Column> get primaryKey => {symbol};
}
