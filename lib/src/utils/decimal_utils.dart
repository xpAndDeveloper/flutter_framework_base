import 'package:decimal/decimal.dart';

class DecimalUtils {
  static Decimal str2Decimal(String? value) {
    if (value == null || value.isEmpty) return Decimal.zero;
    return Decimal.tryParse(value) ?? Decimal.zero;
  }

  static String toStringAsFixed(String? value, {int scale = 2}) {
    final d = str2Decimal(value);
    if (d > Decimal.zero) return d.floor(scale: scale).toStringAsFixed(scale);
    return d.ceil(scale: scale).toStringAsFixed(scale);
  }

  static Decimal toDecimalAsFixed(Decimal value, {int scale = 2}) {
    if (value > Decimal.zero) return value.floor(scale: scale);
    return value.ceil(scale: scale);
  }

  static String toStringAsCeil(String? value) => str2Decimal(value).ceil(scale: 2).toString();

  static String floorToString(String? value, {int scale = 2}) =>
      str2Decimal(value).floor(scale: scale).toString();
}
