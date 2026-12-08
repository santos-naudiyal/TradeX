# TradeX — Requirement-to-Test Mapping

This document maps every mandatory feature and expected scenario from the specification to automated verification in the test suite.

## 1. Watchlist (`test/database/persistence_test.dart`, `test/widget/tradex_flows_test.dart`, `test/widget/granular_rebuild_test.dart`)

| Scenario | Implementation | Verified By |
| :--- | :--- | :--- |
| Create multiple watchlists, rename, delete | `WatchlistRepositoryImpl`, `WatchlistBloc` | `persistence_test.dart`: `Watchlist persistence creates, renames, adds...` |
| Stock picker displays all 10 supported stocks + search + duplicate prevention | `StockPickerSheet`, `StockMaster.search`, `WatchlistStocks` unique constraint | `tradex_flows_test.dart`: `Watchlist creation, empty state, duplicate prevention...` |
| Restart app & restore saved watchlists | Drift SQLite `Watchlists` & `WatchlistStocks` | `persistence_test.dart`: `SQLite restart persistence...`; `tradex_flows_test.dart`: `Restores persisted watchlists...` |
| Reorder stocks & verify symbol-keyed price bindings | `ReorderableListView.builder` + `ValueKey('wl_<id>_<symbol>')` + `BlocSelector` by symbol | `granular_rebuild_test.dart`: `reordering watchlist preserves symbol-keyed live price bindings` |
| Remove stock & stop watchlist-specific updates | `WatchlistRepositoryImpl.removeStock` | `tradex_flows_test.dart`: `Watchlist creation... and removal` |
| Same stock in two watchlists shows identical live prices | Centralized `MarketBloc` keyed by symbol | `tradex_flows_test.dart`: `shared prices across lists` |
| Empty state displayed when no lists or 0 stocks | `EmptyStateView` in `WatchlistPage` | `tradex_flows_test.dart`: `Watchlist creation, empty state...` |
| Tap watchlist row opens prefilled Buy/Sell ticket | `/ticket?symbol=<SYMBOL>` | `tradex_flows_test.dart`: `Watchlist creation... and removal` |

## 2. Live Prices Mimic (`test/unit/market_data_service_test.dart`, `test/bloc/blocs_test.dart`, `test/widget/granular_rebuild_test.dart`, `test/widget/responsive_and_stress_test.dart`)

| Scenario | Implementation | Verified By |
| :--- | :--- | :--- |
| Centralized 10-stock market engine with seeded testing | `MockMarketDataService` + `StockMaster` | `market_data_service_test.dart`: `initializes all 10...`, `produces deterministic ticks...` |
| Only affected cells rebuild on tick | `BlocSelector<MarketBloc, MarketState, StockQuote>` per row | `granular_rebuild_test.dart`: `only affected stock cell rebuilds when a single stock ticks` |
| Smooth updates during scrolling & navigation | `StatefulShellRoute.indexedStack` + granular selectors | `responsive_and_stress_test.dart`: `handles 100 ticks/sec stress mode smoothly during scrolling and navigation` |
| >= 50 ticks/sec overall & configurable debug stress modes (5x / 10x) | `MarketTickFrequency` (`normal`, `stress5x`, `stress10x`) | `market_data_service_test.dart`: `supports stress frequency rates >= 50 ticks/sec overall`; `responsive_and_stress_test.dart` |
| Distinct upward/downward flash colors | `PriceFlashContainer` (`positiveSoft` / `negativeSoft`) | `PriceFlashContainer` + `tradex_flows_test.dart` |
| Simulated-data disclosure badge | `SimulatedFeedBadge` in `MarketOverviewBanner` | `tradex_flows_test.dart`: `Market displays 10 stocks, simulated badge...` |

## 3. Buy/Sell Ticket (`test/unit/money_test.dart`, `test/database/persistence_test.dart`, `test/bloc/blocs_test.dart`, `test/widget/tradex_flows_test.dart`)

| Scenario | Implementation | Verified By |
| :--- | :--- | :--- |
| Live LTP & projected order value update while ticket open | `OrderTicketBloc` subscribed to `MarketRepository.quoteUpdates` | `blocs_test.dart`: `projected value updates live with LTP and executes atomic order` |
| Single immutable LTP snapshot captured at submission | `OrderTicketBloc._onSubmitted` + `TradingServiceImpl` | `blocs_test.dart`: `projected value updates live with LTP and executes atomic order` |
| Reject empty, zero, negative, fractional, insufficient balance, excess sell | `OrderTicketBloc._validatedState` + `TradingServiceImpl` | `blocs_test.dart`: `validates empty, zero, negative, fractional...`; `persistence_test.dart`; `tradex_flows_test.dart` |
| Atomic Buy deducts exact paise, updates weighted avg, persists order | `TradingServiceImpl.executeOrder` in Drift `transaction` | `persistence_test.dart`: `buy deducts exact balance, creates & updates weighted avg holding, logs order` |
| Atomic Sell credits wallet, reduces holding, removes at 0 | `TradingServiceImpl.executeOrder` in Drift `transaction` | `persistence_test.dart`: `sell credits wallet...`; `tradex_flows_test.dart`: `full-sell removal` |
| Confirmation shown strictly after persistence commits | `OrderConfirmationPage` triggered post-transaction | `tradex_flows_test.dart`: `Buy/Sell execution...` |
| Exact integer paise arithmetic & BigInt half-up weighted average | `Money` & `PercentageUtils` | `money_test.dart` |

## 4. Holdings & Order History (`test/unit/holdings_math_test.dart`, `test/bloc/blocs_test.dart`, `test/database/persistence_test.dart`, `test/widget/tradex_flows_test.dart`)

| Scenario | Implementation | Verified By |
| :--- | :--- | :--- |
| Live P&L, current value, invested value, and portfolio aggregates | `HoldingPosition`, `PortfolioSummary`, `HoldingsBloc` | `holdings_math_test.dart`; `blocs_test.dart`: `HoldingsBloc supports sorting modes...` |
| Dynamic sorting (`pnlDesc` default, `pnlAsc`, `symbolAsc`, `currentValueDesc`) | `HoldingsBloc._emitRecomputed` | `blocs_test.dart`: `HoldingsBloc supports sorting modes...` |
| Empty portfolio state & full-sell removal | `HoldingsPage` + `TradingServiceImpl` | `tradex_flows_test.dart`: `full-sell removal` |
| Persisted newest-first Order History | `OrdersRepositoryImpl` + `OrdersPage` | `persistence_test.dart`; `tradex_flows_test.dart` |
| Restart persistence across SQLite reopen | `AppDatabase` + Drift SQLite | `persistence_test.dart`: `SQLite restart persistence...` |
| Compact mobile (`360x640`) & dark mode layout integrity | Responsive `Expanded`/`Flexible`/`FittedBox` rows | `responsive_and_stress_test.dart`: `supports 360x640 compact screens and dark mode without overflow` |
