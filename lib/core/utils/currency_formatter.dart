import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _formatter = NumberFormat('#,##0.00', 'en_US');

  /// Formats amount to Ghanaian Cedis string (e.g. GH₵ 1,250.00)
  static String formatGhs(num amount) {
    return 'GH₵ ${_formatter.format(amount)}';
  }

  /// Formats short amount (e.g. GH₵ 1.25k or GH₵ 12.5k)
  static String formatCompact(num amount) {
    if (amount >= 1000000) {
      return 'GH₵ ${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return 'GH₵ ${(amount / 1000).toStringAsFixed(1)}k';
    }
    return 'GH₵ ${_formatter.format(amount)}';
  }
}
