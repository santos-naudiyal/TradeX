import 'package:drift/drift.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/errors/app_exception.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';
import 'package:tradex/features/trading/domain/services/trading_service.dart';

/// Atomic SQLite-transactional implementation of [TradingService].
///
/// Guarantees wallet balance, holdings, average cost, and order history update
/// together or roll back cleanly on any validation or persistence failure.
class TradingServiceImpl implements TradingService {
  TradingServiceImpl(
    this._db, {
    DateTime Function()? nowProvider,
  }) : _now = nowProvider ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _now;
  bool _isExecuting = false;
  int _referenceSequence = 0;

  @override
  Future<TradeConfirmation> executeOrder(TradeRequest request) async {
    if (_isExecuting) {
      throw const OrderInFlightException();
    }
    _isExecuting = true;

    try {
      final stock = StockMaster.requireBySymbol(request.symbol);
      if (request.quantity <= 0) {
        throw const ValidationException(
          'Quantity must be a positive whole number.',
        );
      }
      if (request.executionPricePaise <= 0) {
        throw const ValidationException(
          'Execution price snapshot must be positive.',
        );
      }

      // Single captured snapshot computation in integer paise.
      final executionPricePaise = request.executionPricePaise;
      final totalValuePaise = request.quantity * executionPricePaise;
      final timestamp = _now().toUtc();
      final reference = _generateReference(timestamp);

      return await _db.transaction(() async {
        final walletRow = await (_db.select(_db.wallet)
              ..where((w) => w.id.equals(1)))
            .getSingle();

        final existingHolding = await (_db.select(_db.holdings)
              ..where((h) => h.symbol.equals(stock.symbol)))
            .getSingleOrNull();

        final int updatedBalancePaise;

        if (request.side == OrderSide.buy) {
          if (walletRow.balancePaise < totalValuePaise) {
            throw InsufficientBalanceException(
              requiredPaise: totalValuePaise,
              availablePaise: walletRow.balancePaise,
            );
          }

          updatedBalancePaise = walletRow.balancePaise - totalValuePaise;
          await (_db.update(_db.wallet)..where((w) => w.id.equals(1))).write(
            WalletCompanion(balancePaise: Value(updatedBalancePaise)),
          );

          if (existingHolding == null) {
            await _db.into(_db.holdings).insert(
              HoldingsCompanion.insert(
                symbol: stock.symbol,
                quantity: request.quantity,
                averageCostPaise: executionPricePaise,
              ),
            );
          } else {
            final newQty = existingHolding.quantity + request.quantity;
            final newAvg = Money.weightedAverageCostPaise(
              existingQuantity: existingHolding.quantity,
              existingAverageCostPaise: existingHolding.averageCostPaise,
              addedQuantity: request.quantity,
              purchasePricePaise: executionPricePaise,
            );
            await (_db.update(_db.holdings)
                  ..where((h) => h.symbol.equals(stock.symbol)))
                .write(
              HoldingsCompanion(
                quantity: Value(newQty),
                averageCostPaise: Value(newAvg),
              ),
            );
          }
        } else {
          final availableQty = existingHolding?.quantity ?? 0;
          if (request.quantity > availableQty) {
            throw InsufficientHoldingsException(
              symbol: stock.symbol,
              requestedQuantity: request.quantity,
              availableQuantity: availableQty,
            );
          }

          updatedBalancePaise = walletRow.balancePaise + totalValuePaise;
          await (_db.update(_db.wallet)..where((w) => w.id.equals(1))).write(
            WalletCompanion(balancePaise: Value(updatedBalancePaise)),
          );

          final remainingQty = availableQty - request.quantity;
          if (remainingQty == 0) {
            await (_db.delete(_db.holdings)
                  ..where((h) => h.symbol.equals(stock.symbol)))
                .go();
          } else {
            await (_db.update(_db.holdings)
                  ..where((h) => h.symbol.equals(stock.symbol)))
                .write(
              HoldingsCompanion(quantity: Value(remainingQty)),
            );
          }
        }

        final orderId = await _db.into(_db.orders).insert(
          OrdersCompanion.insert(
            reference: reference,
            symbol: stock.symbol,
            side: request.side.label,
            quantity: request.quantity,
            executionPricePaise: executionPricePaise,
            totalValuePaise: totalValuePaise,
            timestamp: timestamp,
          ),
        );

        return TradeConfirmation(
          orderId: orderId,
          reference: reference,
          symbol: stock.symbol,
          companyName: stock.companyName,
          side: request.side,
          quantity: request.quantity,
          executionPricePaise: executionPricePaise,
          totalValuePaise: totalValuePaise,
          timestamp: timestamp,
          updatedWalletBalancePaise: updatedBalancePaise,
        );
      });
    } on AppException {
      rethrow;
    } catch (e) {
      throw PersistenceException('Order persistence failed: $e');
    } finally {
      _isExecuting = false;
    }
  }

  String _generateReference(DateTime timestamp) {
    _referenceSequence = (_referenceSequence + 1) % 10000;
    final y = timestamp.year.toString().padLeft(4, '0');
    final m = timestamp.month.toString().padLeft(2, '0');
    final d = timestamp.day.toString().padLeft(2, '0');
    final ms = (timestamp.millisecondsSinceEpoch % 100000)
        .toString()
        .padLeft(5, '0');
    final seq = _referenceSequence.toString().padLeft(4, '0');
    return 'TRX-$y$m$d-$ms$seq';
  }
}
