/// String 扩展方法
extension StringExt on String {
  /// 首字母大写
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// 超过 [maxLength] 时截断并追加省略号
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$ellipsis';
  }

  /// 尝试转为 int，失败返回 null
  int? toIntOrNull() => int.tryParse(this);

  /// 尝试转为 double，失败返回 null
  double? toDoubleOrNull() => double.tryParse(this);
}

/// 可空 String 扩展方法
extension NullableStringExt on String? {
  /// 是否为 null 或空字符串
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// 是否不为 null 且不为空字符串
  bool get isNotNullOrEmpty => !isNullOrEmpty;
}
