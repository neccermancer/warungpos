import 'package:intl/intl.dart';

extension CurrencyExtension on double {
  String get toCurrency =>
      NumberFormat.currency(locale: 'en_MY', symbol: 'RM ').format(this);
}
