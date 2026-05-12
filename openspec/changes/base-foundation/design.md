# Design: base-foundation

## 目录结构

```
lib/
├── src/
│   ├── domain/
│   │   ├── result.dart           # Result<T> sealed class
│   │   ├── exceptions.dart       # AppException 体系
│   │   └── base_controller.dart  # BaseController
│   ├── logger/
│   │   └── app_logger.dart       # AppLogger 抽象接口
│   └── extensions/
│       ├── string_ext.dart       # StringExt
│       ├── list_ext.dart         # ListExt
│       └── date_time_ext.dart    # DateTimeExt
└── flutter_framework_base.dart   # barrel 导出
test/
├── domain/
│   ├── result_test.dart
│   ├── exceptions_test.dart
│   └── base_controller_test.dart
└── extensions/
    ├── string_ext_test.dart
    ├── list_ext_test.dart
    └── date_time_ext_test.dart
```

## Result<T>

```dart
sealed class Result<T> {
  const Result();
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;
  T? get dataOrNull => switch (this) { Success(:final data) => data, _ => null };
  AppException? get errorOrNull => switch (this) { Failure(:final error) => error, _ => null };
  R fold<R>({required R Function(T) onSuccess, required R Function(AppException) onFailure});
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final AppException error;
}
```

## AppException 体系

```dart
abstract class AppException implements Exception {
  const AppException(this.message, {this.cause, this.stackTrace});
  final String message;
  final Object? cause;
  final StackTrace? stackTrace;
}

class ValidationException extends AppException { ... }
class UnexpectedException extends AppException { ... }
```

## AppLogger

```dart
abstract class AppLogger {
  void debug(String message, {Object? error, StackTrace? stackTrace});
  void info(String message, {Object? error, StackTrace? stackTrace});
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {Object? error, StackTrace? stackTrace});
}
```

## BaseController

```dart
abstract class BaseController {
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  bool _disposed = false;
  bool get disposed => _disposed;
  void addSubscription(StreamSubscription<dynamic> sub);
  @mustCallSuper
  void dispose();
}
```

## 扩展方法范围

**StringExt:** isNullOrEmpty, isNotNullOrEmpty, toIntOrNull, toDoubleOrNull, capitalize, truncate

**ListExt:** firstOrNull, lastOrNull, groupBy, distinctBy, chunk

**DateTimeExt:** isToday, isSameDay, startOfDay, endOfDay, format(pattern)
