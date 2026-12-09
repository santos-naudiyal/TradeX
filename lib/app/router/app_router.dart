import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/holdings/presentation/pages/holdings_page.dart';
import 'package:tradex/features/market/presentation/pages/market_page.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/orders/presentation/pages/orders_page.dart';
import 'package:tradex/features/settings/presentation/pages/settings_page.dart';
import 'package:tradex/features/splash/presentation/pages/splash_page.dart';
import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/features/trading/presentation/bloc/order_ticket_bloc.dart';
import 'package:tradex/features/trading/presentation/pages/order_confirmation_page.dart';
import 'package:tradex/features/trading/presentation/pages/order_ticket_page.dart';
import 'package:tradex/features/watchlist/presentation/pages/watchlist_page.dart';
import 'package:tradex/shared/widgets/global_stock_search_sheet.dart';
import 'package:tradex/shared/widgets/tradex_navigation_bars.dart';

/// Builds the application's [GoRouter] preserving state across all 5 tabs.
GoRouter createAppRouter(
  AppDependencies deps, {
  bool showSplash = false,
  Duration splashDuration = const Duration(milliseconds: 1450),
}) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  void openTicket(BuildContext context, String symbol) {
    context.push('/ticket?symbol=${Uri.encodeQueryComponent(symbol)}');
  }

  void openSettings(BuildContext context) {
    context.push('/settings');
  }

  void openGlobalSearch(BuildContext context) {
    GlobalStockSearchSheet.show(
      context,
      onStockSelected: (symbol) => openTicket(context, symbol),
    );
  }

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: showSplash ? '/splash' : '/market',
    routes: [
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/splash',
        pageBuilder: (context, state) => CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: const Duration(milliseconds: 200),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
          child: SplashPage(
            duration: splashDuration,
            onCompleted: () => context.go('/market'),
          ),
        ),
      ),
      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, navigationShell) {
          return CustomTransitionPage<void>(
            key: state.pageKey,
            transitionDuration: showSplash
                ? const Duration(milliseconds: 360)
                : Duration.zero,
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
            child: _TradeXShell(navigationShell: navigationShell),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/market',
                builder: (context, state) => MarketPage(
                  onOpenTicket: (symbol) => openTicket(context, symbol),
                  onOpenSearch: () => openGlobalSearch(context),
                  onOpenSettings: () => openSettings(context),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/watchlist',
                builder: (context, state) => WatchlistPage(
                  onOpenTicket: (symbol) => openTicket(context, symbol),
                  onOpenSearch: () => openGlobalSearch(context),
                  onOpenSettings: () => openSettings(context),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/trade',
                builder: (context, state) {
                  return BlocProvider(
                    create: (_) => OrderTicketBloc(
                      marketRepository: deps.marketRepository,
                      walletRepository: deps.walletRepository,
                      holdingsRepository: deps.holdingsRepository,
                      tradingService: deps.tradingService,
                      initialSymbol: StockMaster.symbols.first,
                    )..add(
                        OrderTicketEvent.started(
                          symbol: StockMaster.symbols.first,
                        ),
                      ),
                    child: OrderTicketPage(
                      isStandaloneRoute: false,
                      onOpenSearch: () => openGlobalSearch(context),
                      onOpenSettings: () => openSettings(context),
                      onOrderConfirmed: (confirmation) {
                        context.push(
                          '/confirmation',
                          extra: (
                            confirmation: confirmation,
                            fromStandaloneTicket: false,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/holdings',
                builder: (context, state) => HoldingsPage(
                  onOpenTicket: (symbol) => openTicket(context, symbol),
                  onExploreMarket: () => context.go('/market'),
                  onOpenSearch: () => openGlobalSearch(context),
                  onOpenSettings: () => openSettings(context),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/orders',
                builder: (context, state) => OrdersPage(
                  onPlaceOrder: () => context.go('/trade'),
                  onOpenSearch: () => openGlobalSearch(context),
                  onOpenSettings: () => openSettings(context),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/ticket',
        builder: (context, state) {
          final symbolParam =
              state.uri.queryParameters['symbol'] ?? StockMaster.symbols.first;
          final sideParam = state.uri.queryParameters['side'];
          final initialSide = sideParam == 'SELL'
              ? OrderSide.sell
              : OrderSide.buy;
          final validSymbol = StockMaster.isSupported(symbolParam)
              ? symbolParam.toUpperCase()
              : StockMaster.symbols.first;

          return BlocProvider(
            create: (_) => OrderTicketBloc(
              marketRepository: deps.marketRepository,
              walletRepository: deps.walletRepository,
              holdingsRepository: deps.holdingsRepository,
              tradingService: deps.tradingService,
              initialSymbol: validSymbol,
              initialSide: initialSide,
            )..add(
                OrderTicketEvent.started(
                  symbol: validSymbol,
                  side: initialSide,
                ),
              ),
            child: OrderTicketPage(
              isStandaloneRoute: true,
              onOrderConfirmed: (confirmation) {
                context.pushReplacement(
                  '/confirmation',
                  extra: (
                    confirmation: confirmation,
                    fromStandaloneTicket: true,
                  ),
                );
              },
            ),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/confirmation',
        builder: (context, state) {
          final payload = state.extra as ({
            TradeConfirmation confirmation,
            bool fromStandaloneTicket,
          });
          return OrderConfirmationPage(
            confirmation: payload.confirmation,
            onDone: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/holdings');
              }
            },
            onViewOrders: () => context.go('/orders'),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}

class _TradeXShell extends StatelessWidget {
  const _TradeXShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: TradeXBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}
