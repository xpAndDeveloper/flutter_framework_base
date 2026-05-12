# flutter_framework_base — 公共 API 约定

## Result 类型

```dart
// lib/src/domain/result.dart
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => isSuccess ? (this as Success<T>).data : null;
  AppException? get errorOrNull => isFailure ? (this as Failure<T>).error : null;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(AppException error) onFailure,
  });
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
// lib/src/domain/exceptions.dart
abstract class AppException implements Exception {
  const AppException(this.message, {this.cause, this.stackTrace});
  final String message;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => 'AppException($message)';
}

// 本模块内置的异常子类
class ValidationException extends AppException {
  const ValidationException(super.message, {super.cause});
}

class UnexpectedException extends AppException {
  const UnexpectedException(super.message, {super.cause, super.stackTrace});
}
```

## Logger

```dart
// 统一日志接口，各模块使用同一 Logger
abstract class AppLogger {
  void debug(String message, {Object? error, StackTrace? stackTrace});
  void info(String message, {Object? error, StackTrace? stackTrace});
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {Object? error, StackTrace? stackTrace});
}
```

## 基类约定

```dart
// BaseController — 持有资源的控制器基类，强制实现 dispose
abstract class BaseController {
  final List<StreamSubscription> _subscriptions = [];
  bool _disposed = false;

  bool get disposed => _disposed;

  void addSubscription(StreamSubscription sub) => _subscriptions.add(sub);

  @mustCallSuper
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
    _disposed = true;
  }
}
```
