/// List 扩展方法
extension ListExt<T> on List<T> {
  /// 返回第一个元素，空列表返回 null
  T? get firstOrNull => isEmpty ? null : first;

  /// 返回最后一个元素，空列表返回 null
  T? get lastOrNull => isEmpty ? null : last;

  /// 按 [keySelector] 分组，返回 `Map<K, List<T>>`
  Map<K, List<T>> groupBy<K>(K Function(T) keySelector) {
    final map = <K, List<T>>{};
    for (final item in this) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// 按 [keySelector] 去重，保留第一次出现的元素
  List<T> distinctBy<K>(K Function(T) keySelector) {
    final seen = <K>{};
    return where((item) => seen.add(keySelector(item))).toList();
  }

  /// 将列表分割为每组 [size] 个元素的子列表
  List<List<T>> chunk(int size) {
    assert(size > 0, 'chunk size must be > 0');
    if (isEmpty) return [];
    return [
      for (var i = 0; i < length; i += size) sublist(i, (i + size).clamp(0, length)),
    ];
  }
}
