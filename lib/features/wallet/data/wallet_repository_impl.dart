import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/wallet/domain/repositories/wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<int> getBalancePaise() async {
    final row = await (_db.select(_db.wallet)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row?.balancePaise ?? AppConstants.defaultInitialWalletPaise;
  }

  @override
  Stream<int> watchBalancePaise() {
    return (_db.select(_db.wallet)..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .map((row) => row?.balancePaise ?? AppConstants.defaultInitialWalletPaise);
  }
}
