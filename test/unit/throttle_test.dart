import 'package:flutter_framework_base/flutter_framework_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Throttle', () {
    test('首次调用立即执行', () {
      var callCount = 0;
      final throttle = Throttle(interval: const Duration(milliseconds: 500));

      throttle(() => callCount++);

      expect(callCount, 1);

      throttle.dispose();
    });

    test('interval 内第二次调用被忽略', () {
      var callCount = 0;
      var now = DateTime(2024);

      final throttle = Throttle(
        interval: const Duration(milliseconds: 500),
        clock: () => now,
      );

      throttle(() => callCount++); // 立即执行
      expect(callCount, 1);

      // 200ms 后再次调用，仍在 interval 内，被忽略
      now = now.add(const Duration(milliseconds: 200));
      throttle(() => callCount++);
      expect(callCount, 1);

      // 再过 100ms，仍在 interval 内
      now = now.add(const Duration(milliseconds: 100));
      throttle(() => callCount++);
      expect(callCount, 1);

      throttle.dispose();
    });

    test('interval 过后调用正常执行', () {
      var callCount = 0;
      var now = DateTime(2024);

      final throttle = Throttle(
        interval: const Duration(milliseconds: 500),
        clock: () => now,
      );

      throttle(() => callCount++);
      expect(callCount, 1);

      // 等待恰好 interval
      now = now.add(const Duration(milliseconds: 500));
      throttle(() => callCount++);
      expect(callCount, 2);

      throttle.dispose();
    });

    test('dispose() 重置状态后首次调用正常执行', () {
      var callCount = 0;
      var now = DateTime(2024);

      final throttle = Throttle(
        interval: const Duration(milliseconds: 500),
        clock: () => now,
      );

      throttle(() => callCount++);
      expect(callCount, 1);

      // 在 interval 内 dispose
      now = now.add(const Duration(milliseconds: 100));
      throttle.dispose();

      // dispose 后状态被清空，下次调用视为首次
      throttle(() => callCount++);
      expect(callCount, 2);

      throttle.dispose();
    });

    test('连续超过 interval 的多次调用均执行', () {
      var callCount = 0;
      var now = DateTime(2024);

      final throttle = Throttle(
        interval: const Duration(milliseconds: 200),
        clock: () => now,
      );

      throttle(() => callCount++);
      expect(callCount, 1);

      now = now.add(const Duration(milliseconds: 200));
      throttle(() => callCount++);
      expect(callCount, 2);

      now = now.add(const Duration(milliseconds: 200));
      throttle(() => callCount++);
      expect(callCount, 3);

      throttle.dispose();
    });

    test('默认 clock 使用 DateTime.now()', () {
      // 验证默认构造不传 clock 时正常工作
      var callCount = 0;
      final throttle = Throttle(interval: const Duration(seconds: 10));

      throttle(() => callCount++);
      expect(callCount, 1);

      // 10 秒内第二次调用被忽略（不依赖 fakeAsync）
      throttle(() => callCount++);
      expect(callCount, 1);

      throttle.dispose();
    });
  });
}
