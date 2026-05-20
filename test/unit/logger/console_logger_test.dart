import 'package:flutter_framework_base/flutter_framework_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ConsoleLogger', () {
    test('默认 minimumLevel 是 debug', () {
      const logger = ConsoleLogger();
      expect(logger.minimumLevel, equals(LogLevel.debug));
    });

    test('minimumLevel 可自定义', () {
      const logger = ConsoleLogger(minimumLevel: LogLevel.warning);
      expect(logger.minimumLevel, equals(LogLevel.warning));
    });

    test('调用 debug/info/warning/error 不抛异常', () {
      const logger = ConsoleLogger();
      expect(() => logger.debug('d'), returnsNormally);
      expect(() => logger.info('i'), returnsNormally);
      expect(() => logger.warning('w'), returnsNormally);
      expect(() => logger.error('e'), returnsNormally);
    });

    test('低于 minimumLevel 的调用不抛异常（静默丢弃）', () {
      const logger = ConsoleLogger(minimumLevel: LogLevel.error);
      expect(() => logger.debug('d'), returnsNormally);
      expect(() => logger.info('i'), returnsNormally);
      expect(() => logger.warning('w'), returnsNormally);
    });

    test('error 级别附带 stackTrace 调用不抛异常', () {
      const logger = ConsoleLogger();
      expect(
        () => logger.error('e', error: Exception('x'), stackTrace: StackTrace.current),
        returnsNormally,
      );
    });
  });
}
