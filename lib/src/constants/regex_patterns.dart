/// 常用正则表达式集合。
///
/// 提供邮箱、手机号、身份证、密码强度等常见校验规则。
abstract final class RegexPatterns {
  /// 邮箱格式（如 user@example.com）
  static final RegExp email = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

  /// 中国大陆手机号（1 开头，第二位 3-9，共 11 位）
  static final RegExp phone = RegExp(r'^1[3-9]\d{9}$');

  /// 18 位居民身份证（最后一位可为 X/x）
  static final RegExp idCard = RegExp(r'^\d{17}[\dXx]$');

  /// 密码强度（必须同时包含字母和数字，长度 ≥ 8）
  static final RegExp password = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');
}
