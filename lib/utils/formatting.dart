import 'package:intl/intl.dart';

String formatCurrency(double amount, {String currencySymbol = 'R'}) {
  return 'R $amount';
}

String formatDateTime(DateTime? time, String format) {
  if(time==null) return '';
  DateFormat formatter = DateFormat(format);
  return formatter.format(time);
}