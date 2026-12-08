/// Typed domain and persistence exceptions for clean user-facing error mapping.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class InvalidSymbolException extends AppException {
  InvalidSymbolException(String symbol)
      : super('Unsupported stock symbol: "$symbol".');
}

final class ValidationException extends AppException {
  const ValidationException(super.message);
}

final class InsufficientBalanceException extends AppException {
  const InsufficientBalanceException({
    required this.requiredPaise,
    required this.availablePaise,
  }) : super('Insufficient wallet balance to complete this order.');

  final int requiredPaise;
  final int availablePaise;
}

final class InsufficientHoldingsException extends AppException {
  const InsufficientHoldingsException({
    required this.symbol,
    required this.requestedQuantity,
    required this.availableQuantity,
  }) : super(
          'Cannot sell $requestedQuantity shares of $symbol. '
          'Available quantity: $availableQuantity.',
        );

  final String symbol;
  final int requestedQuantity;
  final int availableQuantity;
}

final class DuplicateWatchlistStockException extends AppException {
  const DuplicateWatchlistStockException(String symbol)
      : super('$symbol is already in this watchlist.');
}

final class WatchlistException extends AppException {
  const WatchlistException(super.message);
}

final class OrderInFlightException extends AppException {
  const OrderInFlightException()
      : super('An order is already being processed. Please wait.');
}

final class PersistenceException extends AppException {
  const PersistenceException(super.message);
}
