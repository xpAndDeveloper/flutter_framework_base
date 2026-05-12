/// 全局应用常量。
///
/// 提供框架层面统一使用的超时时长、分页、重试等默认配置。
abstract final class AppConstants {
  /// HTTP 连接超时时长
  static const Duration connectTimeout = Duration(seconds: 30);

  /// HTTP 接收超时时长
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// 默认分页大小
  static const int defaultPageSize = 20;

  /// 最大重试次数
  static const int maxRetryCount = 3;
}
