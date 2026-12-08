import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';

/// Authoritative financial execution boundary for atomic Buy and Sell orders.
abstract interface class TradingService {
  Future<TradeConfirmation> executeOrder(TradeRequest request);
}
