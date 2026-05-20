import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('DateUtil', () {
    test('getDateTime parses valid date string', () {
      final dt = DateUtil.getDateTime('2024-01-15 10:30:00');
      expect(dt, isNotNull);
      expect(dt!.year, 2024);
      expect(dt.month, 1);
      expect(dt.day, 15);
    });

    test('getDateTime returns null for invalid string', () {
      expect(DateUtil.getDateTime('not-a-date'), isNull);
    });

    test('getDateStrByMs returns -- for zero milliseconds', () {
      expect(DateUtil.getDateStrByMs(0), '--');
    });

    test('getDateStrByMs formats YEAR_MONTH_DAY correctly', () {
      final ms = DateTime(2024, 6, 15).millisecondsSinceEpoch;
      final result = DateUtil.getDateStrByMs(ms, format: DateFormat.yearMonthDay);
      expect(result, '2024-06-15');
    });

    test('isLeapYearByYear identifies leap years', () {
      expect(DateUtil.isLeapYearByYear(2000), isTrue);
      expect(DateUtil.isLeapYearByYear(2024), isTrue);
      expect(DateUtil.isLeapYearByYear(2023), isFalse);
      expect(DateUtil.isLeapYearByYear(1900), isFalse);
    });

    test('yearAndMonthAndDayIsEqual compares correctly', () {
      final a = DateTime(2024, 3, 15);
      final b = DateTime(2024, 3, 15, 10, 30);
      expect(DateUtil.yearAndMonthAndDayIsEqual(a, b), isTrue);
      final c = DateTime(2024, 3, 16);
      expect(DateUtil.yearAndMonthAndDayIsEqual(a, c), isFalse);
    });

    test('getDurationFromSeconds formats correctly', () {
      expect(DateUtil.getDurationFromSeconds(3661), '01:01:01');
      expect(DateUtil.getDurationFromSeconds(0), '00:00:00');
    });

    test('getZHWeekDay returns correct weekday', () {
      expect(DateUtil.getZHWeekDay(DateTime(2024, 1, 1)), '星期一');
      expect(DateUtil.getZHWeekDay(DateTime(2024, 1, 7)), '星期日');
    });
  });

  group('DecimalUtils', () {
    test('str2Decimal handles null and empty', () {
      expect(DecimalUtils.str2Decimal(null), Decimal.zero);
      expect(DecimalUtils.str2Decimal(''), Decimal.zero);
    });

    test('str2Decimal parses valid decimal', () {
      expect(DecimalUtils.str2Decimal('1.23'), Decimal.parse('1.23'));
    });

    test('toStringAsFixed floors positive numbers', () {
      expect(DecimalUtils.toStringAsFixed('1.236', scale: 2), '1.23');
    });

    test('toStringAsFixed ceils negative numbers', () {
      expect(DecimalUtils.toStringAsFixed('-1.231', scale: 2), '-1.23');
    });

    test('floorToString truncates without rounding', () {
      expect(DecimalUtils.floorToString('2.999', scale: 2), '2.99');
    });
  });

  group('PasswordStrengthChecker', () {
    test('weak password returns weak strength', () {
      expect(PasswordStrengthChecker.getStrength('password'), PasswordStrength.weak);
      expect(PasswordStrengthChecker.getStrength('123456'), PasswordStrength.weak);
    });

    test('strong password returns strong strength', () {
      // 长度14→20, 大小写→10, 数字2个→20, 符号4个→30, 字母+大写+数字+符号→30 = 110分；无连续扣分 → strong
      expect(PasswordStrengthChecker.getStrength('Xk9@Pq2!Mv5#'), PasswordStrength.strong);
    });

    test('length compliance checks 8-16 chars', () {
      expect(PasswordStrengthChecker.lengthCompliance('short'), isFalse);
      expect(PasswordStrengthChecker.lengthCompliance('Abcdefgh'), isTrue);
      expect(PasswordStrengthChecker.lengthCompliance('A' * 17), isFalse);
    });

    test('isValidPassword requires upper, lower, digit', () {
      expect(PasswordStrengthChecker.isValidPassword('abc12345'), isFalse); // 无大写
      expect(PasswordStrengthChecker.isValidPassword('Abc12345'), isTrue);
    });
  });

  group('ThousandSeparatorInputFormatter', () {
    final formatter = ThousandSeparatorInputFormatter();

    TextEditingValue format(String text) {
      return formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length)),
      );
    }

    test('empty input returns empty', () {
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: ''),
      );
      expect(result.text, '');
    });

    test('adds thousand separators', () {
      expect(format('1234567').text, '1,234,567');
    });

    test('dot alone becomes 0.', () {
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        TextEditingValue(text: '.', selection: TextSelection.collapsed(offset: 1)),
      );
      expect(result.text, '0.');
    });

    test('preserves decimal part', () {
      expect(format('1234.56').text, '1,234.56');
    });
  });

  group('RegExpUtil', () {
    test('email matches valid emails', () {
      expect(RegExpUtil.isEmail('user@example.com'), isTrue);
      expect(RegExpUtil.isEmail('not-an-email'), isFalse);
    });

    test('swiftBic matches valid SWIFT codes', () {
      expect(RegExpUtil.isSwiftBic('DEUTDEDB'), isTrue);
      expect(RegExpUtil.isSwiftBic('INVALID'), isFalse);
    });

    test('number matches digit-only strings', () {
      expect(RegExpUtil.number.hasMatch('12345'), isTrue);
      expect(RegExpUtil.number.hasMatch('123a5'), isFalse);
    });
  });
}
