import 'package:intl/intl.dart';

String formatCurrency(num amount, {String symbol = '฿'}) {
  return NumberFormat.currency(
    locale: 'th_TH',
    symbol: '',
    decimalDigits: 2,
  ).format(amount);
}
