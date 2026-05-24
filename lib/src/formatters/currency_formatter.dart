import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

/// 货币格式化工具。
///
/// 将 [Decimal] 或 [double] 值格式化为带千分位和货币符号的字符串。
///
/// ```dart
/// CurrencyFormatter.format(Decimal.parse('1234.56'))        // '¥1,234.56'
/// CurrencyFormatter.format(Decimal.parse('1234.56'), symbol: '$')  // '$1,234.56'
/// CurrencyFormatter.formatDouble(1234.56)                   // '¥1,234.56'
/// ```
abstract final class CurrencyFormatter {
  /// 格式化 [Decimal] 值为货币字符串。
  ///
  /// - [value] 要格式化的金额
  /// - [symbol] 货币符号，默认 `'¥'`
  /// - [decimalPlaces] 小数位数，默认 `2`
  ///
  /// 负数格式示例：`-¥1,234.56`
  static String format(
    Decimal value, {
    String symbol = '¥',
    int decimalPlaces = 2,
  }) {
    final isNegative = value < Decimal.zero;
    final absValue = isNegative ? -value : value;

    final pattern = decimalPlaces > 0
        ? '#,##0.${'0' * decimalPlaces}'
        : '#,##0';
    final formatter = NumberFormat(pattern);
    final formatted = formatter.format(absValue.toDouble());

    return isNegative ? '-$symbol$formatted' : '$symbol$formatted';
  }

  /// 格式化 [double] 值为货币字符串（便捷重载）。
  ///
  /// 内部将 [double] 转换为 [Decimal] 后调用 [format]。
  ///
  /// ```dart
  /// CurrencyFormatter.formatDouble(1234.56)  // '¥1,234.56'
  /// ```
  static String formatDouble(
    double value, {
    String symbol = '¥',
    int decimalPlaces = 2,
  }) {
    return format(
      Decimal.parse(value.toStringAsFixed(decimalPlaces + 2)),
      symbol: symbol,
      decimalPlaces: decimalPlaces,
    );
  }
}

/// 百分比格式化工具。
///
/// 将比率值（如 `0.1`）转换为百分比字符串（如 `'10.00%'`）。
///
/// ```dart
/// PercentFormatter.format(0.1)                        // '10.00%'
/// PercentFormatter.format(0.1, showSign: true)        // '+10.00%'
/// PercentFormatter.format(-0.05)                      // '-5.00%'
/// PercentFormatter.format(0.1, decimalPlaces: 0)      // '10%'
/// ```
abstract final class PercentFormatter {
  /// 格式化比率为百分比字符串。
  ///
  /// - [value] 比率值（`0.1` 表示 `10%`）
  /// - [decimalPlaces] 小数位数，默认 `2`
  /// - [showSign] 为正数时是否显示 `+` 前缀，默认 `false`；负数和零不受影响
  static String format(
    double value, {
    int decimalPlaces = 2,
    bool showSign = false,
  }) {
    final percent = value * 100;
    final body = '${percent.abs().toStringAsFixed(decimalPlaces)}%';

    if (value < 0) {
      return '-$body';
    } else if (value > 0 && showSign) {
      return '+$body';
    } else {
      return body;
    }
  }
}
