// 测试范围：AppException 基类及子类体系
// 覆盖：ValidationException / UnexpectedException 字段、toString 格式、
//       cause/stackTrace 可选性、继承关系
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('AppException', () {
    test('message 正确设置', () {
      const e = ValidationException('字段不能为空');
      expect(e.message, '字段不能为空');
    });

    test('cause 可选', () {
      const e = ValidationException('error');
      expect(e.cause, null);
    });

    test('cause 可设置', () {
      final cause = Exception('原始错误');
      final e = ValidationException('error', cause: cause);
      expect(e.cause, cause);
    });

    test('toString 包含 message', () {
      const e = ValidationException('invalid input');
      expect(e.toString(), contains('invalid input'));
    });

    test('toString_有 cause 时包含 cause 信息', () {
      final cause = Exception('原始错误');
      final e = UnexpectedException('invalid input', cause: cause);
      expect(e.toString(), contains('cause'));
    });

    test('toString_无 cause 时不包含 cause 关键字', () {
      const e = UnexpectedException('invalid input');
      expect(e.toString(), isNot(contains('cause')));
    });

    test('实现 Exception 接口', () {
      const e = ValidationException('error');
      expect(e, isA<Exception>());
    });
  });

  group('ValidationException', () {
    test('是 AppException 的子类', () {
      const e = ValidationException('error');
      expect(e, isA<AppException>());
    });

    test('field 可选', () {
      const e = ValidationException('error');
      expect(e.field, null);
    });

    test('field 可设置', () {
      const e = ValidationException('error', field: 'email');
      expect(e.field, 'email');
    });

    test('toString_包含 ValidationException 类型名', () {
      const e = ValidationException('invalid');
      expect(e.toString(), contains('ValidationException'));
    });

    test('toString_有 field 时包含 field 信息', () {
      const e = ValidationException('invalid', field: 'email');
      expect(e.toString(), contains('email'));
    });

    test('toString_无 field 时不含 field 标记', () {
      const e = ValidationException('invalid');
      expect(e.toString(), isNot(contains('[field:')));
    });

    test('stackTrace 字段来自基类，默认 null', () {
      const e = ValidationException('error');
      expect(e.stackTrace, isNull);
    });
  });

  group('UnexpectedException', () {
    test('是 AppException 的子类', () {
      const e = UnexpectedException('unexpected error');
      expect(e, isA<AppException>());
    });

    test('stackTrace 可选', () {
      const e = UnexpectedException('error');
      expect(e.stackTrace, null);
    });

    test('stackTrace 可设置', () {
      final st = StackTrace.current;
      final e = UnexpectedException('error', stackTrace: st);
      expect(e.stackTrace, st);
    });

    test('cause 可设置', () {
      final cause = Exception('root cause');
      final e = UnexpectedException('wrapper', cause: cause);
      expect(e.cause, same(cause));
    });

    test('toString_包含 UnexpectedException 类型名', () {
      const e = UnexpectedException('oops');
      expect(e.toString(), contains('UnexpectedException'));
    });

    test('toString_包含 message', () {
      const e = UnexpectedException('runtime failure');
      expect(e.toString(), contains('runtime failure'));
    });
  });
}
