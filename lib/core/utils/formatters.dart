import 'package:intl/intl.dart';

/// Date, time, and quantity formatting helpers.
abstract final class AppFormatters {
  static final DateFormat _orderTimestampFormat = DateFormat(
    'dd MMM yyyy, HH:mm:ss',
  );

  static final DateFormat _shortTimeFormat = DateFormat('HH:mm:ss');

  static final NumberFormat _quantityFormat = NumberFormat('#,##,##0', 'en_IN');

  static String formatOrderTimestamp(DateTime dt) =>
      _orderTimestampFormat.format(dt.toLocal());

  static String formatShortTime(DateTime dt) =>
      _shortTimeFormat.format(dt.toLocal());

  static String formatQuantity(int quantity) =>
      _quantityFormat.format(quantity);
}
