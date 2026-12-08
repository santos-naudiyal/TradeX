import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';

abstract interface class HoldingsRepository {
  Stream<List<HoldingEntity>> watchHoldings();
  Future<List<HoldingEntity>> getHoldings();
  Future<HoldingEntity?> getHoldingBySymbol(String symbol);
}
