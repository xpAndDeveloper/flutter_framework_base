import 'package:fake_async/fake_async.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Debouncer', () {
    test('单次调用在 delay 后执行', () {
      fakeAsync((async) {
        var callCount = 0;
        final debouncer = Debouncer(delay: const Duration(milliseconds: 300));

        debouncer(() => callCount++);

        // delay 前不执行
        async.elapse(const Duration(milliseconds: 200));
        expect(callCount, 0);

        // delay 后执行
        async.elapse(const Duration(milliseconds: 100));
        expect(callCount, 1);

        debouncer.dispose();
      });
    });

    test('快速多次调用只执行最后一次', () {
      fakeAsync((async) {
        final executed = <int>[];
        final debouncer = Debouncer(delay: const Duration(milliseconds: 300));

        debouncer(() => executed.add(1));
        async.elapse(const Duration(milliseconds: 100));

        debouncer(() => executed.add(2));
        async.elapse(const Duration(milliseconds: 100));

        debouncer(() => executed.add(3));
        async.elapse(const Duration(milliseconds: 100));

        // 前两次在 delay 内被覆盖，尚未执行
        expect(executed, isEmpty);

        // 最后一次调用后等待 delay
        async.elapse(const Duration(milliseconds: 300));
        expect(executed, [3]);

        debouncer.dispose();
      });
    });

    test('cancel() 后不执行', () {
      fakeAsync((async) {
        var callCount = 0;
        final debouncer = Debouncer(delay: const Duration(milliseconds: 300));

        debouncer(() => callCount++);
        async.elapse(const Duration(milliseconds: 100));

        debouncer.cancel();

        // 等待超过 delay，仍不执行
        async.elapse(const Duration(milliseconds: 400));
        expect(callCount, 0);

        debouncer.dispose();
      });
    });

    test('dispose() 清理定时器，不再执行', () {
      fakeAsync((async) {
        var callCount = 0;
        final debouncer = Debouncer(delay: const Duration(milliseconds: 300));

        debouncer(() => callCount++);
        debouncer.dispose();

        async.elapse(const Duration(milliseconds: 500));
        expect(callCount, 0);
      });
    });

    test('cancel 后可重新调用', () {
      fakeAsync((async) {
        var callCount = 0;
        final debouncer = Debouncer(delay: const Duration(milliseconds: 300));

        debouncer(() => callCount++);
        debouncer.cancel();

        debouncer(() => callCount++);
        async.elapse(const Duration(milliseconds: 300));

        expect(callCount, 1);

        debouncer.dispose();
      });
    });
  });
}
