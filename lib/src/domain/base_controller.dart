import 'dart:async';
import 'package:meta/meta.dart';

/// 持有资源的控制器基类。
///
/// 所有持有 [StreamSubscription]、[AnimationController] 等资源的控制器
/// 必须继承此类，并在子类 [dispose] 中调用 `super.dispose()`。
///
/// ```dart
/// class UserController extends BaseController {
///   UserController(this._service) {
///     addSubscription(_service.userStream.listen(_onUserChanged));
///   }
///
///   final UserService _service;
///
///   @override
///   void dispose() {
///     // 子类资源清理
///     super.dispose(); // 自动取消所有 StreamSubscription
///   }
/// }
/// ```
abstract class BaseController {
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  bool _disposed = false;

  /// 是否已被销毁
  bool get disposed => _disposed;

  /// 注册一个 StreamSubscription，dispose 时自动取消
  void addSubscription(StreamSubscription<dynamic> subscription) {
    assert(!_disposed, 'Cannot add subscription to a disposed controller');
    _subscriptions.add(subscription);
  }

  /// 销毁控制器，取消所有订阅并释放资源。
  /// 子类重写时必须调用 `super.dispose()`。
  @mustCallSuper
  void dispose() {
    if (_disposed) return;
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
    _disposed = true;
  }
}
