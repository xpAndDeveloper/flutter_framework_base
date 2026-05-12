import 'package:flutter/foundation.dart';

/// 节流工具类。
///
/// 在 [interval] 时间窗口内最多执行一次动作，
/// 首次调用立即执行，之后需等待 [interval] 过去才能再次执行。
///
/// ```dart
/// final throttle = Throttle(interval: const Duration(milliseconds: 500));
///
/// // 500ms 内只有第一次调用会被执行
/// throttle(() => print('scroll'));
/// throttle(() => print('scroll')); // 被忽略
/// ```
class Throttle {
  /// 最小执行间隔
  final Duration interval;

  /// 提供当前时间的函数，默认使用 [DateTime.now]。
  /// 可在测试中注入自定义时钟以控制时间。
  final DateTime Function() clock;

  DateTime? _lastExecuted;

  Throttle({
    required this.interval,
    DateTime Function()? clock,
  }) : clock = clock ?? DateTime.now;

  /// 调用节流动作。
  ///
  /// 若距上次执行不足 [interval]，则忽略本次调用。
  void call(VoidCallback action) {
    final now = clock();
    if (_lastExecuted == null || now.difference(_lastExecuted!) >= interval) {
      _lastExecuted = now;
      action();
    }
  }

  /// 重置节流状态，释放资源。
  void dispose() => _lastExecuted = null;
}
