import 'package:flutter/foundation.dart';

/// ViewModel 基类，基于 [ChangeNotifier]。
///
/// 解决 [ChangeNotifier] 在 dispose 后调用 [notifyListeners] 会抛出断言异常的问题。
/// 子类可以在任何时机安全调用 [notifyListeners]，无需手动检查 [isDisposed]。
///
/// ```dart
/// class CounterViewModel extends BaseViewModel {
///   int _count = 0;
///   int get count => _count;
///
///   void increment() {
///     _count++;
///     notifyListeners();
///   }
/// }
/// ```
abstract class BaseViewModel extends ChangeNotifier {
  bool _disposed = false;

  /// 是否已被销毁
  bool get isDisposed => _disposed;

  /// 通知监听器。
  ///
  /// 若已 dispose，调用此方法不会抛出异常，也不会通知监听器。
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  /// 销毁 ViewModel，释放所有监听器。
  ///
  /// dispose 后调用 [notifyListeners] 将静默忽略。
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
