import 'package:tradex/features/orders/domain/entities/order_entity.dart';

/// Immutable order execution input using a single captured LTP snapshot.
final class TradeRequest {
  const TradeRequest({
    required this.symbol,
    required this.side,
    required this.quantity,
    required this.executionPricePaise,
  });

  final String symbol;
  final OrderSide side;
  final int quantity;

  /// Immutable market LTP snapshot captured at submission time.
  final int executionPricePaise;
}
