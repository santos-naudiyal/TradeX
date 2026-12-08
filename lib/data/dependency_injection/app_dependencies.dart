import 'package:tradex/data/database/app_database.dart';
import 'package:tradex/features/holdings/data/holdings_repository_impl.dart';
import 'package:tradex/features/holdings/domain/repositories/holdings_repository.dart';
import 'package:tradex/features/market/data/market_repository_impl.dart';
import 'package:tradex/features/market/data/mock_market_data_service.dart';
import 'package:tradex/features/market/domain/repositories/market_repository.dart';
import 'package:tradex/features/orders/data/orders_repository_impl.dart';
import 'package:tradex/features/orders/domain/repositories/orders_repository.dart';
import 'package:tradex/features/trading/data/trading_service_impl.dart';
import 'package:tradex/features/trading/domain/services/trading_service.dart';
import 'package:tradex/features/wallet/data/wallet_repository_impl.dart';
import 'package:tradex/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:tradex/features/watchlist/data/watchlist_repository_impl.dart';
import 'package:tradex/features/watchlist/domain/repositories/watchlist_repository.dart';

/// Centralized dependency injection container for TradeX.
///
/// Ensures a single centralized [MockMarketDataService], single [AppDatabase],
/// and shared repositories across all screens and BLoCs.
final class AppDependencies {
  AppDependencies._({
    required this.database,
    required this.marketDataService,
    required this.marketRepository,
    required this.watchlistRepository,
    required this.walletRepository,
    required this.holdingsRepository,
    required this.ordersRepository,
    required this.tradingService,
  });

  factory AppDependencies.create({
    AppDatabase? database,
    MockMarketDataService? marketDataService,
  }) {
    final db = database ?? AppDatabase();
    final marketService = marketDataService ?? MockMarketDataService();

    return AppDependencies._(
      database: db,
      marketDataService: marketService,
      marketRepository: MarketRepositoryImpl(marketService),
      watchlistRepository: WatchlistRepositoryImpl(db),
      walletRepository: WalletRepositoryImpl(db),
      holdingsRepository: HoldingsRepositoryImpl(db),
      ordersRepository: OrdersRepositoryImpl(db),
      tradingService: TradingServiceImpl(db),
    );
  }

  final AppDatabase database;
  final MockMarketDataService marketDataService;
  final MarketRepository marketRepository;
  final WatchlistRepository watchlistRepository;
  final WalletRepository walletRepository;
  final HoldingsRepository holdingsRepository;
  final OrdersRepository ordersRepository;
  final TradingService tradingService;

  Future<void> dispose() async {
    marketDataService.dispose();
    await database.close();
  }
}
