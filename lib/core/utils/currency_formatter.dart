import 'package:intl/intl.dart';

class CurrencyFormatter {

  static final indianCurrency =
      NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );
}