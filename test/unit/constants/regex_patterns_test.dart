import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('AppConstants', () {
    test('connectTimeout 应为 Duration(seconds: 30)', () {
      expect(AppConstants.connectTimeout, const Duration(seconds: 30));
    });

    test('receiveTimeout 应为 Duration(seconds: 30)', () {
      expect(AppConstants.receiveTimeout, const Duration(seconds: 30));
    });

    test('defaultPageSize 应为 20', () {
      expect(AppConstants.defaultPageSize, 20);
    });

    test('maxRetryCount 应为 3', () {
      expect(AppConstants.maxRetryCount, 3);
    });
  });

  group('RegexPatterns - email', () {
    test('合法邮箱 user@example.com → true', () {
      expect(RegexPatterns.email.hasMatch('user@example.com'), isTrue);
    });

    test('合法邮箱含点 first.last@sub.domain.org → true', () {
      expect(RegexPatterns.email.hasMatch('first.last@sub.domain.org'), isTrue);
    });

    test('非法：缺少 @ → false', () {
      expect(RegexPatterns.email.hasMatch('not-an-email'), isFalse);
    });

    test('非法：缺少域名后缀 → false', () {
      expect(RegexPatterns.email.hasMatch('user@'), isFalse);
    });

    test('非法：空字符串 → false', () {
      expect(RegexPatterns.email.hasMatch(''), isFalse);
    });
  });

  group('RegexPatterns - phone', () {
    test('合法手机号 13812345678 → true', () {
      expect(RegexPatterns.phone.hasMatch('13812345678'), isTrue);
    });

    test('合法手机号 19900001111 → true', () {
      expect(RegexPatterns.phone.hasMatch('19900001111'), isTrue);
    });

    test('非法：位数不足 12345 → false', () {
      expect(RegexPatterns.phone.hasMatch('12345'), isFalse);
    });

    test('非法：首位第二位为 2 → false', () {
      expect(RegexPatterns.phone.hasMatch('12345678901'), isFalse);
    });

    test('非法：包含非数字字符 → false', () {
      expect(RegexPatterns.phone.hasMatch('1381234567a'), isFalse);
    });
  });

  group('RegexPatterns - password', () {
    test('合法：含字母+数字且>=8位 abc12345 → true', () {
      expect(RegexPatterns.password.hasMatch('abc12345'), isTrue);
    });

    test('合法：含大小写+数字 Abcdef12 → true', () {
      expect(RegexPatterns.password.hasMatch('Abcdef12'), isTrue);
    });

    test('非法：纯数字 12345678 → false', () {
      expect(RegexPatterns.password.hasMatch('12345678'), isFalse);
    });

    test('非法：有字母但不足8位 abc123 → false', () {
      expect(RegexPatterns.password.hasMatch('abc123'), isFalse);
    });

    test('非法：纯字母 abcdefgh → false', () {
      expect(RegexPatterns.password.hasMatch('abcdefgh'), isFalse);
    });
  });

  group('RegexPatterns - idCard', () {
    test('合法：17位数字 + 数字结尾 → true', () {
      expect(RegexPatterns.idCard.hasMatch('11010519491231002X'), isTrue);
    });

    test('合法：17位数字 + x（小写）结尾 → true', () {
      expect(RegexPatterns.idCard.hasMatch('11010519491231002x'), isTrue);
    });

    test('合法：18位全数字 → true', () {
      expect(RegexPatterns.idCard.hasMatch('110105194912310021'), isTrue);
    });

    test('非法：17位 → false', () {
      expect(RegexPatterns.idCard.hasMatch('12345678901234567'), isFalse);
    });

    test('非法：含非法字符 → false', () {
      expect(RegexPatterns.idCard.hasMatch('1101051949123100YY'), isFalse);
    });
  });
}
