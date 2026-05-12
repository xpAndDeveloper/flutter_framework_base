/// 日志抽象接口。
///
/// 具体实现由外部注入，不在本模块实现。
/// 各环境（开发/生产/测试）可注入不同实现。
abstract class AppLogger {
  /// 调试日志（仅开发环境）
  void debug(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });

  /// 普通信息日志
  void info(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });

  /// 警告日志
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });

  /// 错误日志
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });
}
