import 'dart:async';

import 'package:flutter/foundation.dart';

/// 防抖工具类。
///
/// 在最后一次调用后等待 [delay] 时间才真正执行动作，
/// 期间的重复调用会重置计时器。
///
/// ```dart
/// final debouncer = Debouncer(delay: const Duration(milliseconds: 300));
///
/// // 快速连续调用只会在最后一次调用 300ms 后执行一次
/// debouncer(() => print('search'));
/// debouncer(() => print('search'));
/// debouncer(() => print('search')); // 只有这次会执行
/// ```
class Debouncer {
  /// 触发延迟
  final Duration delay;

  Timer? _timer;

  Debouncer({required this.delay});

  /// 调用防抖动作。
  ///
  /// 若在 [delay] 内再次调用，则重置计时器。
  void call(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// 取消待执行的动作。
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// 释放资源，等同于 [cancel]。
  void dispose() => cancel();
}
