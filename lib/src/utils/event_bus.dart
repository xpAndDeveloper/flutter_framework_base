import 'dart:async';

/// 事件总线。
///
/// 基于 [StreamController.broadcast] 实现的轻量级事件总线，
/// 支持按类型过滤订阅。
///
/// ```dart
/// final bus = EventBus();
///
/// // 订阅特定类型的事件
/// bus.on<LoginEvent>().listen((e) => print('用户登录: ${e.userId}'));
///
/// // 发布事件（只有订阅 LoginEvent 的监听器会收到）
/// bus.emit(LoginEvent(userId: '123'));
///
/// // 使用完毕后释放资源
/// bus.dispose();
/// ```
class EventBus {
  final StreamController<Object> _controller =
      StreamController<Object>.broadcast();

  /// 订阅类型为 [T] 的事件流。
  ///
  /// 只有通过 [emit] 发布的 [T] 类型事件才会被推送给该订阅者。
  Stream<T> on<T>() =>
      _controller.stream.where((e) => e is T).cast<T>();

  /// 发布事件。
  ///
  /// 所有订阅了 [event] 运行时类型的监听器都会收到该事件。
  void emit(Object event) => _controller.add(event);

  /// 关闭事件总线，释放底层 [StreamController]。
  ///
  /// 调用后所有订阅的 stream 会收到 done 通知。
  void dispose() => _controller.close();
}
