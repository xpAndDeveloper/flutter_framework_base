import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

/// 测试用具体实现
class _TestViewModel extends BaseViewModel {
  int notifyCount = 0;

  void increment() {
    notifyCount++;
    notifyListeners();
  }
}

void main() {
  group('BaseViewModel', () {
    late _TestViewModel viewModel;

    setUp(() {
      viewModel = _TestViewModel();
    });

    tearDown(() {
      if (!viewModel.isDisposed) viewModel.dispose();
    });

    test('初始 isDisposed 为 false', () {
      expect(viewModel.isDisposed, false);
    });

    test('dispose 后 isDisposed 为 true', () {
      viewModel.dispose();
      expect(viewModel.isDisposed, true);
    });

    test('dispose 前调用 notifyListeners，监听器被调用', () {
      var listenerCallCount = 0;
      viewModel.addListener(() => listenerCallCount++);

      viewModel.increment();

      expect(listenerCallCount, 1);
    });

    test('dispose 前多次 notifyListeners，监听器被调用对应次数', () {
      var listenerCallCount = 0;
      viewModel.addListener(() => listenerCallCount++);

      viewModel.increment();
      viewModel.increment();
      viewModel.increment();

      expect(listenerCallCount, 3);
    });

    test('dispose 后调用 notifyListeners，不抛异常', () {
      viewModel.dispose();

      // 不应抛出任何异常
      expect(() => viewModel.notifyListeners(), returnsNormally);
    });

    test('dispose 后调用 notifyListeners，监听器不被调用', () {
      var listenerCallCount = 0;
      viewModel.addListener(() => listenerCallCount++);

      viewModel.dispose();
      viewModel.notifyListeners();

      expect(listenerCallCount, 0);
    });

    test('dispose 后通过子类方法触发 notifyListeners，不抛异常且监听器不被调用', () {
      var listenerCallCount = 0;
      viewModel.addListener(() => listenerCallCount++);

      viewModel.dispose();
      expect(() => viewModel.increment(), returnsNormally);
      expect(listenerCallCount, 0);
    });

    test('多个监听器在 dispose 前都被通知', () {
      var count1 = 0;
      var count2 = 0;
      viewModel.addListener(() => count1++);
      viewModel.addListener(() => count2++);

      viewModel.increment();

      expect(count1, 1);
      expect(count2, 1);
    });
  });
}
