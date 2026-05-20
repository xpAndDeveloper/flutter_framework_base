import 'package:flutter_framework_base/flutter_framework_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SilentLogger', () {
    test('所有方法调用均不抛异常', () {
      const logger = SilentLogger();
      expect(() => logger.debug('d'), returnsNormally);
      expect(() => logger.info('i'), returnsNormally);
      expect(() => logger.warning('w'), returnsNormally);
      expect(() => logger.error('e'), returnsNormally);
    });

    test('传入 error 和 stackTrace 也不抛异常', () {
      const logger = SilentLogger();
      expect(
        () => logger.error('e',
            error: Exception('x'), stackTrace: StackTrace.current),
        returnsNormally,
      );
    });

    test('实现 AppLogger 接口', () {
      const AppLogger logger = SilentLogger();
      expect(logger, isA<AppLogger>());
    });
  });
}
