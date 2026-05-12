import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('StringExt', () {
    group('isNullOrEmpty', () {
      test('null 返回 true', () => expect((null as String?).isNullOrEmpty, true));
      test('空字符串返回 true', () => expect(''.isNullOrEmpty, true));
      test('非空字符串返回 false', () => expect('hello'.isNullOrEmpty, false));
      test('空白字符串返回 false', () => expect(' '.isNullOrEmpty, false));
    });

    group('isNotNullOrEmpty', () {
      test('null 返回 false', () => expect((null as String?).isNotNullOrEmpty, false));
      test('空字符串返回 false', () => expect(''.isNotNullOrEmpty, false));
      test('非空字符串返回 true', () => expect('hello'.isNotNullOrEmpty, true));
    });

    group('toIntOrNull', () {
      test('有效整数字符串', () => expect('42'.toIntOrNull(), 42));
      test('无效字符串返回 null', () => expect('abc'.toIntOrNull(), null));
      test('小数字符串返回 null', () => expect('3.14'.toIntOrNull(), null));
      test('空字符串返回 null', () => expect(''.toIntOrNull(), null));
    });

    group('toDoubleOrNull', () {
      test('整数字符串', () => expect('42'.toDoubleOrNull(), 42.0));
      test('小数字符串', () => expect('3.14'.toDoubleOrNull(), 3.14));
      test('无效字符串返回 null', () => expect('abc'.toDoubleOrNull(), null));
    });

    group('capitalize', () {
      test('首字母大写', () => expect('hello'.capitalize(), 'Hello'));
      test('空字符串', () => expect(''.capitalize(), ''));
      test('已大写', () => expect('Hello'.capitalize(), 'Hello'));
      test('单字符', () => expect('a'.capitalize(), 'A'));
    });

    group('truncate', () {
      test('短于 maxLength 不截断', () => expect('hello'.truncate(10), 'hello'));
      test('等于 maxLength 不截断', () => expect('hello'.truncate(5), 'hello'));
      test('超过 maxLength 截断并加省略号', () => expect('hello world'.truncate(5), 'hello...'));
      test('自定义省略号', () => expect('hello world'.truncate(5, ellipsis: '…'), 'hello…'));
    });
  });
}
