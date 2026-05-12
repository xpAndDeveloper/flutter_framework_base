// AppException 基类及子类体系。
//
// 所有业务异常继承 AppException，不直接使用 Exception 或 Error。
// 各模块通过继承扩展自己的异常类型：
// - NetworkException（flutter_framework_network）
// - StorageException（flutter_framework_storage）

/// 框架异常基类
abstract class AppException implements Exception {
  const AppException(
    this.message, {
    this.cause,
    this.stackTrace,
  });

  /// 人类可读的错误描述
  final String message;

  /// 原始异常（可选）
  final Object? cause;

  /// 堆栈信息（可选）
  final StackTrace? stackTrace;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other.runtimeType == runtimeType &&
          other is AppException &&
          other.message == message &&
          other.cause == cause;

  @override
  int get hashCode => Object.hash(runtimeType, message, cause);

  @override
  String toString() => '$runtimeType: $message${cause != null ? ' (cause: $cause)' : ''}';
}

/// 输入验证失败异常
class ValidationException extends AppException {
  const ValidationException(
    super.message, {
    this.field,
    super.cause,
  });

  /// 验证失败的字段名（可选）
  final String? field;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ValidationException &&
          other.message == message &&
          other.field == field &&
          other.cause == cause;

  @override
  int get hashCode => Object.hash(runtimeType, message, field, cause);

  @override
  String toString() =>
      'ValidationException: $message${field != null ? ' [field: $field]' : ''}';
}

/// 未预期的运行时异常，用于包装 catch 到的未知错误
class UnexpectedException extends AppException {
  const UnexpectedException(
    super.message, {
    super.cause,
    super.stackTrace,
  });
}
