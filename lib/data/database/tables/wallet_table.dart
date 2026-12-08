// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Singleton wallet balance persisted strictly in integer paise.
class Wallet extends Table {
  IntColumn get id => integer()();
  IntColumn get balancePaise =>
      integer().check(balancePaise.isBiggerOrEqualValue(0))();

  @override
  Set<Column> get primaryKey => {id};
}
