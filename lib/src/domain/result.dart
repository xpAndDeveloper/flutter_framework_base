import 'package:flutter_framework_base/src/domain/exceptions.dart';

/// 统一的操作结果类型。
///
/// 所有可能失败的操作必须返回 [Result<T>]，禁止直接 throw。
///
/// ```dart
/// Future<Result<User>> getUser(String id) async {
///   try {
///     final user = await _api.fetchUser(id);
///     return Success(user);
///   } catch (e, st) {
///     return Failure(UnexpectedException(e.toString(), stackTrace: st));
///   }
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// 是否成功
  bool get isSuccess => this is Success<T>;

  /// 是否失败
  bool get isFailure => this is Failure<T>;

  /// 成功时返回数据，失败时返回 null
  T? get dataOrNull => switch (this) {
        Success(:final data) => data,
        Failure() => null,
      };

  /// 失败时返回异常，成功时返回 null
  AppException? get errorOrNull => switch (this) {
        Failure(:final error) => error,
        Success() => null,
      };

  /// 根据结果类型调用对应回调
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(AppException error) onFailure,
  }) =>
      switch (this) {
        Success(:final data) => onSuccess(data),
        Failure(:final error) => onFailure(error),
      };

  /// 成功时对数据进行变换，失败时透传错误
  Result<R> map<R>(R Function(T data) transform) => switch (this) {
        Success(:final data) => Success(transform(data)),
        Failure(:final error) => Failure<R>(error),
      };
}

/// 成功结果
final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;

  @override
  String toString() => 'Success($data)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T> && runtimeType == other.runtimeType && data == other.data;

  @override
  int get hashCode => data.hashCode;
}

/// 失败结果
final class Failure<T> extends Result<T> {
  const Failure(this.error);

  final AppException error;

  @override
  String toString() => 'Failure($error)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure<T> && runtimeType == other.runtimeType && error == other.error;

  @override
  int get hashCode => error.hashCode;
}
