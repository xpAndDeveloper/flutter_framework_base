enum DateFormat {
  DEFAULT,
  NORMAL,
  YEAR_MONTH_DAY_HOUR_MINUTE,
  YEAR_MONTH_DAY,
  YEAR_MONTH,
  YEAR,
  MONTH_DAY,
  MONTH_DAY_HOUR_MINUTE,
  HOUR_MINUTE_SECOND,
  HOUR_MINUTE,
  ZH_DEFAULT,
  ZH_NORMAL,
  ZH_YEAR_MONTH_DAY_HOUR_MINUTE,
  ZH_YEAR_MONTH_DAY,
  ZH_YEAR_MONTH,
  ZH_MONTH_DAY,
  ZH_MONTH_DAY_HOUR_MINUTE,
  ZH_HOUR_MINUTE_SECOND,
  ZH_HOUR_MINUTE,
}

const Map<int, int> _monthDay = {
  1: 31, 2: 28, 3: 31, 4: 30, 5: 31, 6: 30,
  7: 31, 8: 31, 9: 30, 10: 31, 11: 30, 12: 31,
};

typedef RelativeTimeLabels = Map<String, String>;

class DateUtil {
  static DateTime? getDateTime(String dateStr) => DateTime.tryParse(dateStr);

  static DateTime getDateTimeByMs(int milliseconds, {bool isUtc = false}) =>
      DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: isUtc);

  static int? getDateMsByTimeStr(String dateStr) =>
      DateTime.tryParse(dateStr)?.millisecondsSinceEpoch;

  static int getNowDateMs() => DateTime.now().millisecondsSinceEpoch;

  static String? getNowDateStr() => getDateStrByDateTime(DateTime.now());

  static String? getDateStrByTimeStr(String dateStr, {DateFormat format = DateFormat.NORMAL, String? dateSeparate, String? timeSeparate}) {
    final dt = getDateTime(dateStr);
    if (dt == null) return null;
    return getDateStrByDateTime(dt, format: format, dateSeparate: dateSeparate, timeSeparate: timeSeparate);
  }

  static String? getDateStrByMs(int milliseconds, {DateFormat format = DateFormat.NORMAL, String? dateSeparate, String? timeSeparate}) {
    if (milliseconds == 0) return '--';
    final dateTime = getDateTimeByMs(milliseconds);
    return getDateStrByDateTime(dateTime, format: format, dateSeparate: dateSeparate, timeSeparate: timeSeparate);
  }

  static String? getDateStrByDateTime(DateTime? dateTime, {DateFormat format = DateFormat.NORMAL, String? dateSeparate, String? timeSeparate}) {
    if (dateTime == null) return null;
    String dateStr = dateTime.toString();
    if (isZHFormat(format)) {
      dateStr = formatZHDateTime(dateStr, format, timeSeparate);
    } else {
      dateStr = formatDateTime(dateStr, format, dateSeparate, timeSeparate);
    }
    return dateStr;
  }

  static String formatZHDateTime(String time, DateFormat format, String? timeSeparate) {
    time = _convertToZHDateTimeString(time, timeSeparate);
    switch (format) {
      case DateFormat.ZH_NORMAL:
        time = time.substring(0, 'yyyy年MM月dd日 HH时mm分ss秒'.length - (timeSeparate == null || timeSeparate.isEmpty ? 0 : 1));
      case DateFormat.ZH_YEAR_MONTH_DAY_HOUR_MINUTE:
        time = time.substring(0, 'yyyy年MM月dd日 HH时mm分'.length - (timeSeparate == null || timeSeparate.isEmpty ? 0 : 1));
      case DateFormat.ZH_YEAR_MONTH_DAY:
        time = time.substring(0, 'yyyy年MM月dd日'.length);
      case DateFormat.ZH_YEAR_MONTH:
        time = time.substring(0, 'yyyy年MM月'.length);
      case DateFormat.ZH_MONTH_DAY:
        time = time.substring('yyyy年'.length, 'yyyy年MM月dd日'.length);
      case DateFormat.ZH_MONTH_DAY_HOUR_MINUTE:
        time = time.substring('yyyy年'.length, 'yyyy年MM月dd日 HH时mm分'.length - (timeSeparate == null || timeSeparate.isEmpty ? 0 : 1));
      case DateFormat.ZH_HOUR_MINUTE_SECOND:
        time = time.substring('yyyy年MM月dd日 '.length, 'yyyy年MM月dd日 HH时mm分ss秒'.length - (timeSeparate == null || timeSeparate.isEmpty ? 0 : 1));
      case DateFormat.ZH_HOUR_MINUTE:
        time = time.substring('yyyy年MM月dd日 '.length, 'yyyy年MM月dd日 HH时mm分'.length - (timeSeparate == null || timeSeparate.isEmpty ? 0 : 1));
      default:
        break;
    }
    return time;
  }

  static String formatDateTime(String time, DateFormat format, String? dateSeparate, String? timeSeparate) {
    switch (format) {
      case DateFormat.NORMAL:
        time = time.substring(0, 'yyyy-MM-dd HH:mm:ss'.length);
      case DateFormat.YEAR_MONTH_DAY_HOUR_MINUTE:
        time = time.substring(0, 'yyyy-MM-dd HH:mm'.length);
      case DateFormat.YEAR_MONTH_DAY:
        time = time.substring(0, 'yyyy-MM-dd'.length);
      case DateFormat.YEAR_MONTH:
        time = time.substring(0, 'yyyy-MM'.length);
      case DateFormat.YEAR:
        time = time.substring(0, 'yyyy'.length);
      case DateFormat.MONTH_DAY:
        time = time.substring('yyyy-'.length, 'yyyy-MM-dd'.length);
      case DateFormat.MONTH_DAY_HOUR_MINUTE:
        time = time.substring('yyyy-'.length, 'yyyy-MM-dd HH:mm'.length);
      case DateFormat.HOUR_MINUTE_SECOND:
        time = time.substring('yyyy-MM-dd '.length, 'yyyy-MM-dd HH:mm:ss'.length);
      case DateFormat.HOUR_MINUTE:
        time = time.substring('yyyy-MM-dd '.length, 'yyyy-MM-dd HH:mm'.length);
      default:
        break;
    }
    return _dateTimeSeparate(time, dateSeparate, timeSeparate);
  }

  static bool isZHFormat(DateFormat format) {
    return format == DateFormat.ZH_DEFAULT ||
        format == DateFormat.ZH_NORMAL ||
        format == DateFormat.ZH_YEAR_MONTH_DAY_HOUR_MINUTE ||
        format == DateFormat.ZH_YEAR_MONTH_DAY ||
        format == DateFormat.ZH_YEAR_MONTH ||
        format == DateFormat.ZH_MONTH_DAY ||
        format == DateFormat.ZH_MONTH_DAY_HOUR_MINUTE ||
        format == DateFormat.ZH_HOUR_MINUTE_SECOND ||
        format == DateFormat.ZH_HOUR_MINUTE;
  }

  static String _convertToZHDateTimeString(String time, String? timeSeparate) {
    time = time.replaceFirst('-', '年');
    time = time.replaceFirst('-', '月');
    time = time.replaceFirst(' ', '日 ');
    if (timeSeparate == null || timeSeparate.isEmpty) {
      time = time.replaceFirst(':', '时');
      time = time.replaceFirst(':', '分');
      time = time.replaceFirst('.', '秒');
      time = '${time}毫秒';
    } else {
      time = time.replaceAll(':', timeSeparate);
    }
    return time;
  }

  static String _dateTimeSeparate(String time, String? dateSeparate, String? timeSeparate) {
    if (dateSeparate != null) time = time.replaceAll('-', dateSeparate);
    if (timeSeparate != null) time = time.replaceAll(':', timeSeparate);
    return time;
  }

  static String? getWeekDayByMs(int milliseconds, {bool isUtc = false}) =>
      getWeekDay(getDateTimeByMs(milliseconds, isUtc: isUtc));

  static String? getZHWeekDayByMs(int milliseconds, {bool isUtc = false}) =>
      getZHWeekDay(getDateTimeByMs(milliseconds, isUtc: isUtc));

  static String? getWeekDay(DateTime? dateTime) {
    if (dateTime == null) return null;
    const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return weekdays[dateTime.weekday - 1];
  }

  static String? getZHWeekDay(DateTime? dateTime) {
    if (dateTime == null) return null;
    const weekdays = ['星期一', '星期二', '星期三', '星期四', '星期五', '星期六', '星期日'];
    return weekdays[dateTime.weekday - 1];
  }

  static bool isLeapYearByDateTime(DateTime dateTime) => isLeapYearByYear(dateTime.year);
  static bool isLeapYearByYear(int year) => year % 4 == 0 && year % 100 != 0 || year % 400 == 0;

  static bool isYesterdayByMillis(int millis, int locMillis) =>
      isYesterday(DateTime.fromMillisecondsSinceEpoch(millis), DateTime.fromMillisecondsSinceEpoch(locMillis));

  static bool isYesterday(DateTime dateTime, DateTime locDateTime) {
    if (yearIsEqual(dateTime, locDateTime)) {
      return getDayOfYear(locDateTime) - getDayOfYear(dateTime) == 1;
    }
    return locDateTime.year - dateTime.year == 1 && dateTime.month == 12 && locDateTime.month == 1 && dateTime.day == 31 && locDateTime.day == 1;
  }

  static int getDayOfYearByMillis(int millis) => getDayOfYear(DateTime.fromMillisecondsSinceEpoch(millis));

  static int getDayOfYear(DateTime dateTime) {
    int days = dateTime.day;
    for (int i = 1; i < dateTime.month; i++) {
      days += _monthDay[i]!;
    }
    if (isLeapYearByYear(dateTime.year) && dateTime.month > 2) days++;
    return days;
  }

  static bool yearIsEqualByMillis(int millis, int locMillis) =>
      yearIsEqual(DateTime.fromMillisecondsSinceEpoch(millis), DateTime.fromMillisecondsSinceEpoch(locMillis));

  static bool yearIsEqual(DateTime dateTime, DateTime locDateTime) => dateTime.year == locDateTime.year;

  static bool yearAndMonthIsEqual(DateTime dateTime, DateTime locDateTime) =>
      dateTime.year == locDateTime.year && dateTime.month == locDateTime.month;

  static bool yearAndMonthAndDayIsEqual(DateTime dateTime, DateTime locDateTime) =>
      dateTime.year == locDateTime.year && dateTime.month == locDateTime.month && dateTime.day == locDateTime.day;

  static int getNowTimestamp() => DateTime.now().millisecondsSinceEpoch ~/ 1000;

  static String tranTimestampHMS(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000).toString();
    return date.substring('yyyy-MM-dd '.length, 'yyyy-MM-dd '.length + 8);
  }

  static String getDurationFromSeconds(int sec) {
    final duration = Duration(seconds: sec);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(duration.inHours)}:${two(duration.inMinutes.remainder(60))}:${two(duration.inSeconds.remainder(60))}';
  }

  static String getDurationFromMinutes(int minutes) {
    final duration = Duration(minutes: minutes);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(duration.inHours)}:${two(duration.inMinutes.remainder(60))}:${two(duration.inSeconds.remainder(60))}';
  }

  static const num ONE_MINUTE = 60000;
  static const num ONE_HOUR = 3600000;
  static const num ONE_DAY = 86400000;
  static const num ONE_WEEK = 604800000;

  /// [labels] 可注入本地化文字，key: secondAgo/minuteAgo/hourAgo/yesterday/dayAgo/monthAgo/yearAgo
  static String timeAgo(
    int milliseconds, {
    Map<String, String> labels = const {
      'secondAgo': '秒前',
      'minuteAgo': '分钟前',
      'hourAgo': '小时前',
      'yesterday': '昨天',
      'dayAgo': '天前',
      'monthAgo': '月前',
      'yearAgo': '年前',
    },
  }) {
    final num delta = DateTime.now().millisecondsSinceEpoch - milliseconds;
    if (delta < 1 * ONE_MINUTE) {
      final s = (delta / 1000).floor();
      return '${s <= 0 ? 1 : s}${labels['secondAgo']}';
    }
    if (delta < 60 * ONE_MINUTE) {
      final m = (delta / 1000 / 60).floor();
      return '${m <= 0 ? 1 : m}${labels['minuteAgo']}';
    }
    if (delta < 24 * ONE_HOUR) {
      final h = (delta / 1000 / 60 / 60).floor();
      return '${h <= 0 ? 1 : h}${labels['hourAgo']}';
    }
    if (delta < 48 * ONE_HOUR) return labels['yesterday']!;
    if (delta < 30 * ONE_DAY) {
      final d = (delta / 1000 / 60 / 60 / 24).floor();
      return '${d <= 0 ? 1 : d}${labels['dayAgo']}';
    }
    if (delta < 12 * 4 * ONE_WEEK) {
      final mo = (delta / 1000 / 60 / 60 / 24 / 30).floor();
      return '${mo <= 0 ? 1 : mo}${labels['monthAgo']}';
    }
    final y = (delta / 1000 / 60 / 60 / 24 / 30 / 365).floor();
    return '${y <= 0 ? 1 : y}${labels['yearAgo']}';
  }

  static String getTimeOld(
    DateTime oldDate, {
    Map<String, String> labels = const {'today': '今天', 'yesterday': '昨天'},
  }) {
    final newDate = DateTime.now();
    if (yearAndMonthAndDayIsEqual(newDate, oldDate)) return labels['today']!;
    final dayDate = newDate.subtract(const Duration(days: 1));
    if (yearAndMonthAndDayIsEqual(dayDate, oldDate)) return labels['yesterday']!;
    if (yearIsEqual(dayDate, oldDate)) return getDateStrByMs(oldDate.millisecondsSinceEpoch, format: DateFormat.MONTH_DAY) ?? '';
    return getDateStrByMs(oldDate.millisecondsSinceEpoch, format: DateFormat.YEAR_MONTH_DAY) ?? '';
  }
}
