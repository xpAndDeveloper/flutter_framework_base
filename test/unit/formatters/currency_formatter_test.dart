import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  // -------------------------------------------------------------------------
  group('CurrencyFormatter.format', () {
    test('正数金额格式化为带千分位和货币符号的字符串', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('1234.56')),
        equals('¥1,234.56'),
      );
    });

    test('零值格式化为 ¥0.00', () {
      expect(
        CurrencyFormatter.format(Decimal.zero),
        equals('¥0.00'),
      );
    });

    test('负数金额前缀为负号和货币符号', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('-1234.56')),
        equals('-¥1,234.56'),
      );
    });

    test('自定义 symbol', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('1234.56'), symbol: '\$'),
        equals('\$1,234.56'),
      );
    });

    test('大额千分位正确', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('1234567.89')),
        equals('¥1,234,567.89'),
      );
    });

    test('decimalPlaces=0 整数格式', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('1234'), decimalPlaces: 0),
        equals('¥1,234'),
      );
    });

    test('小于 1 的正数格式化', () {
      expect(
        CurrencyFormatter.format(Decimal.parse('0.5')),
        equals('¥0.50'),
      );
    });
  });

  // -------------------------------------------------------------------------
  group('CurrencyFormatter.formatDouble', () {
    test('double 值格式化正确', () {
      expect(
        CurrencyFormatter.formatDouble(1234.56),
        equals('¥1,234.56'),
      );
    });

    test('负 double 值格式化正确', () {
      expect(
        CurrencyFormatter.formatDouble(-99.9),
        equals('-¥99.90'),
      );
    });

    test('自定义 symbol 和 decimalPlaces', () {
      expect(
        CurrencyFormatter.formatDouble(500.0, symbol: 'USD ', decimalPlaces: 2),
        equals('USD 500.00'),
      );
    });
  });

  // -------------------------------------------------------------------------
  group('PercentFormatter.format', () {
    test('正比率格式化为百分比字符串', () {
      expect(PercentFormatter.format(0.1), equals('10.00%'));
    });

    test('负比率格式化带负号', () {
      expect(PercentFormatter.format(-0.05), equals('-5.00%'));
    });

    test('showSign=true 正数加 + 前缀', () {
      expect(PercentFormatter.format(0.1, showSign: true), equals('+10.00%'));
    });

    test('showSign=true 负数不加 + 前缀', () {
      expect(PercentFormatter.format(-0.05, showSign: true), equals('-5.00%'));
    });

    test('showSign=true 零值不加符号', () {
      expect(PercentFormatter.format(0.0, showSign: true), equals('0.00%'));
    });

    test('decimalPlaces=0 整数百分比', () {
      expect(PercentFormatter.format(0.1, decimalPlaces: 0), equals('10%'));
    });

    test('100% 格式化正确', () {
      expect(PercentFormatter.format(1.0), equals('100.00%'));
    });

    test('超过 100% 的值格式化正确', () {
      expect(PercentFormatter.format(1.5), equals('150.00%'));
    });

    test('接近 0 的极小值格式化正确', () {
      expect(PercentFormatter.format(0.0001), equals('0.01%'));
    });
  });
}
