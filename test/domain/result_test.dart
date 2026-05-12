// 测试范围：Result<T> sealed class，含 Success / Failure 两个子类
// 覆盖：构造、isSuccess/isFailure、dataOrNull/errorOrNull、
//       fold 两分支、map 转换/传播、链式 map、== 与 hashCode、toString
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('Result', () {
    group('Success', () {
      test('isSuccess 返回 true', () {
        const result = Success(42);
        expect(result.isSuccess, true);
      });

      test('isFailure 返回 false', () {
        const result = Success(42);
        expect(result.isFailure, false);
      });

      test('dataOrNull 返回数据', () {
        const result = Success('hello');
        expect(result.dataOrNull, 'hello');
      });

      test('errorOrNull 返回 null', () {
        const result = Success(42);
        expect(result.errorOrNull, null);
      });

      test('fold 调用 onSuccess', () {
        const result = Success(10);
        final value = result.fold(
          onSuccess: (data) => data * 2,
          onFailure: (_) => -1,
        );
        expect(value, 20);
      });

      test('fold_onSuccess_不调用_onFailure', () {
        var failureCalled = false;
        const result = Success(1);
        result.fold(
          onSuccess: (_) {},
          onFailure: (_) => failureCalled = true,
        );
        expect(failureCalled, false);
      });

      test('map_成功时对数据进行转换', () {
        const result = Success(5);
        final mapped = result.map((v) => v * 3);
        expect(mapped.isSuccess, true);
        expect(mapped.dataOrNull, 15);
      });

      test('map_改变泛型类型', () {
        const result = Success(42);
        final mapped = result.map((v) => v.toString());
        expect(mapped, isA<Success<String>>());
        expect(mapped.dataOrNull, '42');
      });

      test('map_链式调用', () {
        const result = Success(2);
        final chained = result.map((v) => v * 10).map((v) => 'val=$v');
        expect(chained.dataOrNull, 'val=20');
      });

      test('两个值相同的 Success 相等', () {
        const a = Success(42);
        const b = Success(42);
        expect(a, equals(b));
      });

      test('两个值不同的 Success 不相等', () {
        const a = Success(1);
        const b = Success(2);
        expect(a, isNot(equals(b)));
      });

      test('hashCode_值相同则相同', () {
        const a = Success(42);
        const b = Success(42);
        expect(a.hashCode, b.hashCode);
      });

      test('toString_包含 Success 和数据', () {
        const result = Success(99);
        expect(result.toString(), contains('Success'));
        expect(result.toString(), contains('99'));
      });
    });

    group('Failure', () {
      test('isSuccess 返回 false', () {
        final result = Failure<int>(const ValidationException('invalid'));
        expect(result.isSuccess, false);
      });

      test('isFailure 返回 true', () {
        final result = Failure<int>(const ValidationException('invalid'));
        expect(result.isFailure, true);
      });

      test('dataOrNull 返回 null', () {
        final result = Failure<int>(const ValidationException('invalid'));
        expect(result.dataOrNull, null);
      });

      test('errorOrNull 返回异常', () {
        const exception = ValidationException('invalid');
        final result = Failure<int>(exception);
        expect(result.errorOrNull, exception);
      });

      test('fold 调用 onFailure', () {
        final result = Failure<int>(const ValidationException('invalid'));
        final value = result.fold(
          onSuccess: (data) => data,
          onFailure: (e) => -1,
        );
        expect(value, -1);
      });

      test('fold_onFailure_不调用_onSuccess', () {
        var successCalled = false;
        final result = Failure<int>(const ValidationException('err'));
        result.fold(
          onSuccess: (_) => successCalled = true,
          onFailure: (_) {},
        );
        expect(successCalled, false);
      });

      test('map_Failure 不调用转换函数，透传错误', () {
        const exception = UnexpectedException('oops');
        const result = Failure<int>(exception);
        var transformCalled = false;
        final mapped = result.map<String>((v) {
          transformCalled = true;
          return v.toString();
        });
        expect(transformCalled, false);
        expect(mapped.isFailure, true);
        expect(mapped.errorOrNull, same(exception));
      });

      test('map_Failure 在类型变换中保留原始 error', () {
        const exception = ValidationException('bad');
        const result = Failure<int>(exception);
        final mapped = result.map<double>((v) => v.toDouble());
        expect(mapped.errorOrNull, same(exception));
      });

      test('两个错误相同的 Failure 相等', () {
        const e = ValidationException('err');
        const a = Failure<int>(e);
        const b = Failure<int>(e);
        expect(a, equals(b));
      });

      test('hashCode_错误相同则相同', () {
        const e = ValidationException('err');
        const a = Failure<int>(e);
        const b = Failure<int>(e);
        expect(a.hashCode, b.hashCode);
      });

      test('toString_包含 Failure', () {
        final result = Failure<int>(const ValidationException('bad'));
        expect(result.toString(), contains('Failure'));
      });
    });

    group('泛型', () {
      test('支持 nullable 类型', () {
        const result = Success<String?>(null);
        expect(result.isSuccess, true);
        expect(result.dataOrNull, null);
      });

      test('支持复杂类型', () {
        const result = Success<List<int>>([1, 2, 3]);
        expect(result.dataOrNull, [1, 2, 3]);
      });

      test('Failure 可持有任意 AppException 子类', () {
        const e = UnexpectedException('runtime error');
        final result = Failure<Map<String, dynamic>>(e);
        expect(result.errorOrNull, isA<UnexpectedException>());
      });
    });
  });
}
