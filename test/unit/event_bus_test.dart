import 'package:flutter_framework_base/flutter_framework_base.dart';
import 'package:flutter_test/flutter_test.dart';

// 用于测试的事件类型
class LoginEvent {
  final String userId;
  const LoginEvent(this.userId);
}

class LogoutEvent {
  final String userId;
  const LogoutEvent(this.userId);
}

class DataEvent {
  final int value;
  const DataEvent(this.value);
}

void main() {
  group('EventBus', () {
    late EventBus bus;

    setUp(() {
      bus = EventBus();
    });

    tearDown(() {
      bus.dispose();
    });

    test('订阅者收到匹配类型事件', () async {
      final received = <LoginEvent>[];

      bus.on<LoginEvent>().listen(received.add);
      bus.emit(const LoginEvent('user-1'));

      // 等待 microtask 队列处理
      await Future<void>.delayed(Duration.zero);

      expect(received.length, 1);
      expect(received.first.userId, 'user-1');
    });

    test('订阅者不收到非匹配类型事件', () async {
      final received = <LoginEvent>[];

      bus.on<LoginEvent>().listen(received.add);
      bus.emit(const LogoutEvent('user-1')); // 不同类型
      bus.emit(const DataEvent(42)); // 不同类型

      await Future<void>.delayed(Duration.zero);

      expect(received, isEmpty);
    });

    test('多个订阅者都能收到同一事件', () async {
      final received1 = <LoginEvent>[];
      final received2 = <LoginEvent>[];
      final received3 = <LoginEvent>[];

      bus.on<LoginEvent>().listen(received1.add);
      bus.on<LoginEvent>().listen(received2.add);
      bus.on<LoginEvent>().listen(received3.add);

      bus.emit(const LoginEvent('user-1'));

      await Future<void>.delayed(Duration.zero);

      expect(received1.length, 1);
      expect(received2.length, 1);
      expect(received3.length, 1);
    });

    test('dispose() 后 stream 完成', () async {
      var isDone = false;

      bus.on<LoginEvent>().listen(
            (_) {},
            onDone: () => isDone = true,
          );

      bus.dispose();

      await Future<void>.delayed(Duration.zero);

      expect(isDone, isTrue);
    });

    test('不同类型的订阅者互不干扰', () async {
      final loginEvents = <LoginEvent>[];
      final logoutEvents = <LogoutEvent>[];

      bus.on<LoginEvent>().listen(loginEvents.add);
      bus.on<LogoutEvent>().listen(logoutEvents.add);

      bus.emit(const LoginEvent('user-1'));
      bus.emit(const LogoutEvent('user-2'));

      await Future<void>.delayed(Duration.zero);

      expect(loginEvents.length, 1);
      expect(loginEvents.first.userId, 'user-1');
      expect(logoutEvents.length, 1);
      expect(logoutEvents.first.userId, 'user-2');
    });

    test('连续发布多个事件均被接收', () async {
      final received = <DataEvent>[];

      bus.on<DataEvent>().listen(received.add);

      bus.emit(const DataEvent(1));
      bus.emit(const DataEvent(2));
      bus.emit(const DataEvent(3));

      await Future<void>.delayed(Duration.zero);

      expect(received.length, 3);
      expect(received.map((e) => e.value).toList(), [1, 2, 3]);
    });
  });
}
