import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tradex/app/router/app_router.dart';
import 'package:tradex/app/theme/tradex_theme.dart';
import 'package:tradex/app/theme/theme_cubit.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/data/dependency_injection/app_dependencies.dart';
import 'package:tradex/features/holdings/presentation/bloc/holdings_bloc.dart';
import 'package:tradex/features/market/presentation/bloc/market_bloc.dart';
import 'package:tradex/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:tradex/features/wallet/presentation/bloc/wallet_cubit.dart';
import 'package:tradex/features/watchlist/presentation/bloc/watchlist_bloc.dart';

class TradeXApp extends StatefulWidget {
  const TradeXApp({
    super.key,
    required this.dependencies,
    this.initialThemeMode = ThemeMode.light,
    this.showSplash = false,
    this.splashDuration = const Duration(milliseconds: 1450),
  });

  final AppDependencies dependencies;
  final ThemeMode initialThemeMode;
  final bool showSplash;
  final Duration splashDuration;

  @override
  State<TradeXApp> createState() => _TradeXAppState();
}

class _TradeXAppState extends State<TradeXApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(
      widget.dependencies,
      showSplash: widget.showSplash,
      splashDuration: widget.splashDuration,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deps = widget.dependencies;

    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => ThemeCubit(widget.initialThemeMode),
        ),
        BlocProvider<MarketBloc>(
          create: (_) =>
              MarketBloc(deps.marketRepository)
                ..add(const MarketEvent.started()),
        ),
        BlocProvider<WatchlistBloc>(
          create: (_) =>
              WatchlistBloc(deps.watchlistRepository)
                ..add(const WatchlistEvent.started()),
        ),
        BlocProvider<WalletCubit>(
          create: (_) => WalletCubit(deps.walletRepository),
        ),
        BlocProvider<HoldingsBloc>(
          create: (_) => HoldingsBloc(
            holdingsRepository: deps.holdingsRepository,
            marketRepository: deps.marketRepository,
          )..add(const HoldingsEvent.started()),
        ),
        BlocProvider<OrdersBloc>(
          create: (_) =>
              OrdersBloc(deps.ordersRepository)
                ..add(const OrdersEvent.started()),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: TradeXTheme.light(),
            darkTheme: TradeXTheme.dark(),
            themeMode: themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
