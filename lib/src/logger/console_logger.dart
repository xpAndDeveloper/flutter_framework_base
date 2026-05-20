import 'dart:developer' as dev;
import 'app_logger.dart';
import 'log_level.dart';

class ConsoleLogger implements AppLogger {
  const ConsoleLogger({this.minimumLevel = LogLevel.debug});

  final LogLevel minimumLevel;

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.debug, message, error: error, stackTrace: stackTrace);

  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.info, message, error: error, stackTrace: stackTrace);

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.warning, message, error: error, stackTrace: stackTrace);

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) =>
      _log(LogLevel.error, message, error: error, stackTrace: stackTrace);

  void _log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (level.index < minimumLevel.index) return;

    final now = DateTime.now();
    final time =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    final label = '[${level.name.toUpperCase()}]';
    final output = '$label $time  $message';

    dev.log(
      output,
      name: 'AppLogger',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
