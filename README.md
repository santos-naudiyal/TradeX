<p align="center">
  <img src="assets/branding/tradex_app_icon.png" alt="TradeX App Icon" width="112" />
</p>

<h1 align="center">TradeX</h1>

<p align="center">
  <strong>Real-time markets. Precise execution.</strong>
</p>

<p align="center">
  Offline-first simulated equities trading application built with Flutter, pairing a high-frequency mock market-data engine with integer-paise financial arithmetic, granular per-row UI rebuilds, and persistent local SQLite storage via Drift.
</p>

---

## Quick Start

### Prerequisites
- **Flutter SDK** (`stable` channel, Dart `^3.11.1`; verified with Flutter `3.41.4`)
- A connected Android/iOS device or emulator, or desktop target (Windows, macOS, Linux)

> **Platform Note:** Local persistence uses Drift SQLite (`sqlite3_flutter_libs`) for Android, iOS, Windows, macOS, and Linux. Web (`chrome`) is not configured with `sqlite3.wasm` / `drift_worker.js`.

### Run the App
No backend, API keys, or code generation steps are required—all generated files (`*.g.dart`, `*.freezed.dart`) are checked in.

```bash
flutter pub get
flutter run
```

Or in a single command:

```bash
flutter pub get && flutter run
```

### Run Verification Checks

```bash
flutter analyze
flutter test
```

---

## Branding, App Icon & Splash Screen

TradeX ships with a unified institutional obsidian-emerald brand system (`#080D17` -> `#0D2C26` with `#10B981` precision emerald accents) across native OS launchers and in-app Flutter surfaces:

### 1. Cross-Platform App Icons
- **Master Assets:** `assets/branding/tradex_app_icon.png` (`1024×1024` squircle) and `assets/branding/tradex_logo_mark.png` (`1024×1024` transparent mark).
- **Android:** Legacy mipmap icons (`mdpi` through `xxxhdpi`) plus **Adaptive Icons** (`mipmap-anydpi-v26/ic_launcher.xml` with `drawable-nodpi/ic_launcher_foreground.png` & `ic_launcher_background.png` safe-zone framing).
- **iOS:** Full `AppIcon.appiconset` (`20pt`–`1024pt`, opaque RGB for App Store compliance).
- **macOS & Windows:** `AppIcon.appiconset` (`16px`–`1024px`) and multi-resolution `windows/runner/resources/app_icon.ico` (`16px`–`256px`).
- **Web:** `web/favicon.png`, `Icon-192.png`, `Icon-512.png`, maskable PWA icons, and themed `web/manifest.json`.

### 2. Zero-Flash Native Launch & Animated Splash Screen
- **Native Cold-Start Continuity:**
  - **Android:** `LaunchTheme` (`values`, `values-night`, `values-v31`, `values-night-v31`) with `#080D17` background, `launch_background.xml` (`drawable`, `drawable-v21`, `drawable-v23`), and Android 12+ `windowSplashScreenBackground` / `windowSplashScreenAnimatedIcon`.
  - **iOS:** `LaunchScreen.storyboard` + `LaunchImage.imageset` (`1x`/`2x`/`3x`) matching `#080D17`.
  - **Web:** Styled dark obsidian-emerald pre-Flutter loader in `web/index.html`.
- **In-App Animated `SplashPage` (`lib/features/splash/`):**
  - Renders the resolution-independent vector `TradeXBrandMark` (`CustomPainter`) with a staggered emblem scale-in, ascending emerald vector sweep, wordmark reveal, and progress sweep while Drift SQLite and `MockMarketDataService` initialize in parallel, then cross-dissolves smoothly into `/market`.

---

## Supported Instruments

All market feeds, watchlists, search modals, and trading flows operate strictly over TradeX's 10 NSE symbols defined in `lib/core/constants/stock_master.dart`:

| Symbol       | Company                        | Starting Price |
| :----------- | :----------------------------- | -------------: |
| `RELIANCE`   | Reliance Industries Ltd.       |      ₹2,945.50 |
| `TCS`        | Tata Consultancy Services Ltd. |      ₹4,120.75 |
| `INFY`       | Infosys Ltd.                   |      ₹1,865.20 |
| `HDFCBANK`   | HDFC Bank Ltd.                 |      ₹1,742.80 |
| `ICICIBANK`  | ICICI Bank Ltd.                |      ₹1,298.40 |
| `SBIN`       | State Bank of India            |        ₹834.65 |
| `ITC`        | ITC Ltd.                       |        ₹478.90 |
| `LT`         | Larsen & Toubro Ltd.           |      ₹3,685.10 |
| `BHARTIARTL` | Bharti Airtel Ltd.             |      ₹1,615.35 |
| `AXISBANK`   | Axis Bank Ltd.                 |      ₹1,182.60 |

Initial simulated wallet balance: **₹10,00,000.00** (`100,000,000` paise).

---

## Features Implemented

### 1. Live Prices Mimic (`Market`)
- Single centralized `MockMarketDataService` generates NSE-style `₹0.05` (`5`-paise) aligned ticks with mild mean-reversion beyond ±5%.
- Displays all 10 stocks with symbol, company name, LTP, ₹ change, `%` change, market breadth (`ADV / DEC / FLAT`), search filter, and sort options (`Default`, `Symbol A–Z`, `Top Gainers`, `Top Losers`, `Price High–Low`).
- Each row uses `BlocSelector<MarketBloc, MarketState, StockQuote>` and `PriceFlashContainer` (green/red tick flash) so only the ticking row rebuilds.
- **Configurable Tick Rate (Debug / Stress Mode)** in **Settings** (`tune` icon):
  - **Normal:** 1 tick/sec per stock (10 ticks/sec total)
  - **Stress 5x:** 5 ticks/sec per stock (50 ticks/sec total)
  - **Stress 10x:** 10 ticks/sec per stock (100 ticks/sec total)

### 2. Multi-Watchlist (`Watchlist`)
- Create, rename, and delete multiple watchlists (seeded with a default `Core Watchlist` on first launch).
- Add stocks via a picker showing all 10 supported stocks with live LTP, search, and `ADDED` duplicate prevention.
- Drag-and-drop reorder within a watchlist (`ReorderableListView.builder` keyed by `ValueKey('wl_<id>_<symbol>')` so live price bindings stay locked to the right stock).
- Remove stocks from a watchlist, empty state handling, shared live prices across lists, tap-to-open Buy/Sell ticket, and full SQLite persistence across restarts.

### 3. Buy/Sell Ticket & Order History (`Trade` / `Orders`)
- Pre-fills stock when opened from Market, Watchlist, Holdings, or Global Search (`/ticket?symbol=<SYMBOL>`).
- Live LTP and projected order value (`quantity × LTP`) update in real time while the ticket is open.
- Inline validation blocks empty input, fractional/decimal quantities, zero/negative values, insufficient wallet balance (Buy), and quantities exceeding holdings (Sell).
- Captures a single immutable LTP snapshot on submit and executes atomically in a Drift SQLite transaction (`TradingServiceImpl.executeOrder`): updates wallet balance, creates/updates holdings (BigInt half-up weighted average cost) or deletes holdings at zero quantity, and logs the executed order.
- Navigates to an **Order Confirmation** screen and persists wallet balance and newest-first **Orders** ledger across restarts.

### 4. Portfolio & Live P&L (`Holdings`)
- Displays held positions with symbol, quantity, average cost, live LTP, current value, and unrealized P&L (`₹` and `%`).
- Top **Portfolio Summary** aggregates total current value, total invested, and total unrealized P&L (`₹` and `%`), matching the exact sum of individual rows.
- Sortable by `P&L High–Low` (default), `P&L Low–High`, `Symbol A–Z`, and `Current Value`, dynamically reordering as live prices cross thresholds.
- Tapping any row opens the Buy/Sell ticket pre-filled for that stock; empty state is shown when no positions are held.

---

## Architecture & Folder Structure

```text
assets/
├── branding/                     # Master app icon & vector logo mark PNGs
└── fonts/                        # Bundled Inter font family (400–700)

lib/
├── main.dart                     # App entry point
├── app/
│   ├── app.dart                  # MultiBlocProvider & MaterialApp.router
│   ├── bootstrap.dart            # Dependency initialization & benchmark hook
│   ├── router/app_router.dart    # GoRouter (splash + 5-tab shell + ticket/confirmation/settings)
│   └── theme/                    # Light/Dark themes, typography, ThemeCubit
├── core/
│   ├── constants/                # AppConstants & StockMaster (10-stock universe)
│   ├── errors/                   # Typed domain & persistence exceptions
│   ├── money/money.dart          # Integer-paise Money & BigInt weighted avg math
│   └── utils/                    # Indian formatters & basis-point PercentageUtils
├── data/
│   ├── database/                 # Drift AppDatabase & SQLite tables
│   └── dependency_injection/     # Centralized AppDependencies container
├── features/
│   ├── splash/                   # Animated branded SplashPage launch experience
│   ├── market/                   # MockMarketDataService, MarketBloc, MarketPage
│   ├── watchlist/                # WatchlistRepository, WatchlistBloc, WatchlistPage
│   ├── trading/                  # TradingServiceImpl, OrderTicketBloc, Confirmation
│   ├── holdings/                 # HoldingsBloc, HoldingsPage, PortfolioSummaryHeader
│   ├── orders/                   # OrdersRepository, OrdersBloc, OrdersPage
│   ├── wallet/                   # WalletRepository, WalletCubit
│   └── settings/                 # Theme & tick-frequency stress mode settings
└── shared/widgets/               # AppBar, BottomNav, BrandMark, Search, Sparkline, Badges
```

---

## Money & Precision Design

- All prices, balances, order totals, and P&L values are stored and calculated strictly in **integer paise** (`1 INR = 100 paise`) via `Money` (`lib/core/money/money.dart`).
- Weighted average cost (`Money.weightedAverageCostPaise`) and percentage basis points (`PercentageUtils.calculateBasisPoints`) use **`BigInt` half-up rounding** to avoid IEEE-754 floating-point drift.
- Formatting uses integer division and modulo (`~/ 100`, `% 100`) paired with `en_IN` Indian numbering (`₹10,00,000.00`).

---

## Verification & Docs

- [Requirement-to-Test Mapping](docs/requirement_test_mapping.md)
- [Walkthrough Recording Plan](docs/walkthrough_plan.md)
- Screenshots in `docs/screenshots/`:
  - `01_market_light.png`, `02_watchlist.png`, `03_order_ticket.png`, `04_order_confirmation.png`, `05_holdings.png`, `06_orders.png`, `07_market_dark.png`
