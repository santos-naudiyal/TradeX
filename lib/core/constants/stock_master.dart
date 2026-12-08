import 'package:tradex/core/errors/app_exception.dart';

/// Immutable metadata definition for a supported equity instrument.
final class StockDefinition {
  const StockDefinition({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.startingPricePaise,
  });

  final String id;
  final String symbol;
  final String companyName;
  final int startingPricePaise;
}

/// Centralized stock master for TradeX.
///
/// This is the single source of truth for the fixed 10-stock universe.
/// Do not duplicate stock metadata or starting prices elsewhere.
abstract final class StockMaster {
  static const List<StockDefinition> stocks = [
    StockDefinition(
      id: 'STK_01',
      symbol: 'RELIANCE',
      companyName: 'Reliance Industries Ltd.',
      startingPricePaise: 294550, // ₹2,945.50
    ),
    StockDefinition(
      id: 'STK_02',
      symbol: 'TCS',
      companyName: 'Tata Consultancy Services Ltd.',
      startingPricePaise: 412075, // ₹4,120.75
    ),
    StockDefinition(
      id: 'STK_03',
      symbol: 'INFY',
      companyName: 'Infosys Ltd.',
      startingPricePaise: 186520, // ₹1,865.20
    ),
    StockDefinition(
      id: 'STK_04',
      symbol: 'HDFCBANK',
      companyName: 'HDFC Bank Ltd.',
      startingPricePaise: 174280, // ₹1,742.80
    ),
    StockDefinition(
      id: 'STK_05',
      symbol: 'ICICIBANK',
      companyName: 'ICICI Bank Ltd.',
      startingPricePaise: 129840, // ₹1,298.40
    ),
    StockDefinition(
      id: 'STK_06',
      symbol: 'SBIN',
      companyName: 'State Bank of India',
      startingPricePaise: 83465, // ₹834.65
    ),
    StockDefinition(
      id: 'STK_07',
      symbol: 'ITC',
      companyName: 'ITC Ltd.',
      startingPricePaise: 47890, // ₹478.90
    ),
    StockDefinition(
      id: 'STK_08',
      symbol: 'LT',
      companyName: 'Larsen & Toubro Ltd.',
      startingPricePaise: 368510, // ₹3,685.10
    ),
    StockDefinition(
      id: 'STK_09',
      symbol: 'BHARTIARTL',
      companyName: 'Bharti Airtel Ltd.',
      startingPricePaise: 161535, // ₹1,615.35
    ),
    StockDefinition(
      id: 'STK_10',
      symbol: 'AXISBANK',
      companyName: 'Axis Bank Ltd.',
      startingPricePaise: 118260, // ₹1,182.60
    ),
  ];

  static final Map<String, StockDefinition> _bySymbol = {
    for (final stock in stocks) stock.symbol: stock,
  };

  static List<String> get symbols =>
      List.unmodifiable(stocks.map((s) => s.symbol));

  static bool isSupported(String symbol) =>
      _bySymbol.containsKey(symbol.trim().toUpperCase());

  static StockDefinition? findBySymbol(String symbol) =>
      _bySymbol[symbol.trim().toUpperCase()];

  static StockDefinition requireBySymbol(String symbol) {
    final normalized = symbol.trim().toUpperCase();
    final stock = _bySymbol[normalized];
    if (stock == null) {
      throw InvalidSymbolException(symbol);
    }
    return stock;
  }

  /// Filters the 10 supported stocks by symbol or company name.
  static List<StockDefinition> search(String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return stocks;
    return stocks
        .where(
          (stock) =>
              stock.symbol.toLowerCase().contains(trimmed) ||
              stock.companyName.toLowerCase().contains(trimmed),
        )
        .toList(growable: false);
  }
}
