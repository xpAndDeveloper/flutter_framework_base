import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  test('flutter_framework_base library exports Result and AppException', () {
    // 验证 barrel 正确导出核心类型
    const result = Success<int>(1);
    expect(result.isSuccess, isTrue);

    const exception = ValidationException('test');
    expect(exception.message, equals('test'));
  });
}
