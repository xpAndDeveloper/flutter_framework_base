import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

/// 测试用具体实现
class _TestController extends BaseController {
  int disposeCallCount = 0;

  @override
  void dispose() {
    disposeCallCount++;
    super.dispose();
  }
}

void main() {
  group('BaseController', () {
    late _TestController controller;

    setUp(() {
      controller = _TestController();
    });

    tearDown(() {
      if (!controller.disposed) controller.dispose();
    });

    test('初始 disposed 为 false', () {
      expect(controller.disposed, false);
    });

    test('dispose 后 disposed 为 true', () {
      controller.dispose();
      expect(controller.disposed, true);
    });

    test('dispose 调用自定义逻辑', () {
      controller.dispose();
      expect(controller.disposeCallCount, 1);
    });

    test('addSubscription 后 dispose 会取消订阅', () async {
      var received = <int>[];
      final controller2 = StreamController<int>();

      controller.addSubscription(
        controller2.stream.listen(received.add),
      );

      controller2.add(1);
      await Future.microtask(() {});
      expect(received, [1]);

      controller.dispose();

      controller2.add(2);
      await Future.microtask(() {});
      // dispose 后不再收到新数据
      expect(received, [1]);

      await controller2.close();
    });

    test('多个订阅都会被 dispose 取消', () async {
      final counts = [0, 0];
      final streams = [StreamController<int>(), StreamController<int>()];

      controller.addSubscription(streams[0].stream.listen((_) => counts[0]++));
      controller.addSubscription(streams[1].stream.listen((_) => counts[1]++));

      streams[0].add(1);
      streams[1].add(1);
      await Future.microtask(() {});
      expect(counts, [1, 1]);

      controller.dispose();

      streams[0].add(2);
      streams[1].add(2);
      await Future.microtask(() {});
      expect(counts, [1, 1]);

      await Future.wait(streams.map((s) => s.close()));
    });
  });
}
