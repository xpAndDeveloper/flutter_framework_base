import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('DateTimeExt', () {
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    final tomorrow = today.add(const Duration(days: 1));

    group('isToday', () {
      test('今天返回 true', () => expect(today.isToday, true));
      test('昨天返回 false', () => expect(yesterday.isToday, false));
      test('明天返回 false', () => expect(tomorrow.isToday, false));
    });

    group('isSameDay', () {
      test('同一天返回 true', () {
        final a = DateTime(2024, 1, 15, 10, 0);
        final b = DateTime(2024, 1, 15, 22, 30);
        expect(a.isSameDay(b), true);
      });
      test('不同天返回 false', () {
        final a = DateTime(2024, 1, 15);
        final b = DateTime(2024, 1, 16);
        expect(a.isSameDay(b), false);
      });
    });

    group('startOfDay', () {
      test('返回当天 00:00:00', () {
        final dt = DateTime(2024, 3, 15, 14, 30, 45);
        final start = dt.startOfDay;
        expect(start, DateTime(2024, 3, 15, 0, 0, 0, 0, 0));
      });
    });

    group('endOfDay', () {
      test('返回当天 23:59:59.999', () {
        final dt = DateTime(2024, 3, 15, 8, 0);
        final end = dt.endOfDay;
        expect(end, DateTime(2024, 3, 15, 23, 59, 59, 999, 999));
      });
    });

    group('format', () {
      test('yyyy-MM-dd 格式', () {
        final dt = DateTime(2024, 3, 5);
        expect(dt.format('yyyy-MM-dd'), '2024-03-05');
      });
      test('dd/MM/yyyy 格式', () {
        final dt = DateTime(2024, 3, 5);
        expect(dt.format('dd/MM/yyyy'), '05/03/2024');
      });
      test('HH:mm 格式', () {
        final dt = DateTime(2024, 1, 1, 9, 5);
        expect(dt.format('HH:mm'), '09:05');
      });
    });
  });
}
