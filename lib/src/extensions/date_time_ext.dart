/// DateTime 扩展方法
extension DateTimeExt on DateTime {
  /// 是否是今天
  bool get isToday => isSameDay(DateTime.now());

  /// 是否与 [other] 是同一天（忽略时分秒）
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// 当天的开始时间（00:00:00.000000）
  DateTime get startOfDay => DateTime(year, month, day);

  /// 当天的结束时间（23:59:59.999999）
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999, 999);

  /// 按指定 [pattern] 格式化日期时间
  ///
  /// 支持：yyyy MM dd HH mm ss
  String format(String pattern) {
    return pattern
        .replaceAll('yyyy', year.toString().padLeft(4, '0'))
        .replaceAll('MM', month.toString().padLeft(2, '0'))
        .replaceAll('dd', day.toString().padLeft(2, '0'))
        .replaceAll('HH', hour.toString().padLeft(2, '0'))
        .replaceAll('mm', minute.toString().padLeft(2, '0'))
        .replaceAll('ss', second.toString().padLeft(2, '0'));
  }
}
