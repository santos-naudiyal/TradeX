/// Application-wide domain and financial configuration constants.
abstract final class AppConstants {
  static const String appName = 'TradeX';
  static const String appTagline = 'Real-time markets. Precise execution.';
  static const String appVersion = '1.0.0';

  /// Default starting wallet balance: ₹10,00,000.00 (100,000,000 paise).
  static const int defaultInitialWalletPaise = 100000000;

  /// Minimum allowed simulated stock price in paise (₹1.00) to avoid zero/negative prices.
  static const int minStockPricePaise = 100;

  /// Default watchlist name created on initial launch.
  static const String defaultWatchlistName = 'Core Watchlist';

  /// Default stocks seeded into the initial watchlist on fresh install.
  static const List<String> defaultWatchlistSymbols = [
    'RELIANCE',
    'TCS',
    'INFY',
    'HDFCBANK',
    'ICICIBANK',
  ];

  /// Maximum watchlist name length.
  static const int maxWatchlistNameLength = 32;
}
