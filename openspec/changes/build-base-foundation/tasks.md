## 1. 项目结构搭建

- [ ] 1.1 创建 `lib/src/domain/` 目录结构
- [ ] 1.2 创建 `lib/src/data/` 目录结构
- [ ] 1.3 创建 `lib/src/presentation/` 目录结构
- [ ] 1.4 创建 `test/unit/` 和 `test/unit/extensions/` 目录结构
- [ ] 1.5 创建 `test/widget/` 目录结构

## 2. Domain 层：核心类型

- [ ] 2.1 实现 `lib/src/domain/result.dart`：`Result<T>` sealed class，含 `Success<T>`、`Failure<T>`、`fold`、`dataOrNull`、`errorOrNull`
- [ ] 2.2 实现 `lib/src/domain/exceptions.dart`：`AppException` 抽象类、`ValidationException`、`UnexpectedException`
- [ ] 2.3 实现 `lib/src/domain/app_logger.dart`：`AppLogger` 抽象接口（4 个 log level 方法）
- [ ] 2.4 实现 `lib/src/domain/base_controller.dart`：`BaseController`（StreamSubscription 管理、dispose、disposed 标志）

## 3. Domain 层：测试

- [ ] 3.1 编写 `test/unit/result_test.dart`：覆盖 Success / Failure 构造、fold、dataOrNull、errorOrNull、异步包裹模式
- [ ] 3.2 编写 `test/unit/exceptions_test.dart`：覆盖每个异常子类的构造和 toString
- [ ] 3.3 编写 `test/unit/base_controller_test.dart`：覆盖 addSubscription、dispose（取消订阅）、disposed 状态、多订阅场景

## 4. Data 层：Logger 实现

- [ ] 4.1 实现 `lib/src/data/console_logger.dart`：`ConsoleLogger` 使用 `dart:developer` 的 `log()` 输出，带 level 标签

## 5. Presentation 层：基类

- [ ] 5.1 实现 `lib/src/presentation/base_widget.dart`：`BaseWidget extends StatelessWidget`（const 构造）、`BaseStatefulWidget<T extends BaseController>`
- [ ] 5.2 实现 `lib/src/presentation/base_view_model.dart`：`BaseViewModel extends ChangeNotifier`，含 disposed 安全守卫

## 6. Presentation 层：测试

- [ ] 6.1 编写 `test/widget/base_widget_test.dart`：验证 BaseWidget 可 const 构造、BaseStatefulWidget 类型参数绑定
- [ ] 6.2 编写 `test/unit/base_view_model_test.dart`：验证 dispose 后 notifyListeners 不抛异常、dispose 前正常通知

## 7. Dart 扩展

- [ ] 7.1 实现 `lib/src/extensions/string_ext.dart`：`isBlank`、`isNotBlank`、`isEmail`、`isPhone`、`toIntOrNull`、`toDoubleOrNull`、`truncate`、`toCapitalized`
- [ ] 7.2 实现 `lib/src/extensions/list_ext.dart`：`firstOrNull`、`lastOrNull`、`distinctBy`、`groupBy`、`sortedBy`
- [ ] 7.3 实现 `lib/src/extensions/datetime_ext.dart`：`isToday`、`isYesterday`、`isTomorrow`、`isSameDay`、`toDisplayString`、`toTimeString`

## 8. Dart 扩展：测试

- [ ] 8.1 编写 `test/unit/extensions/string_ext_test.dart`：每个方法含边界值测试（空字符串、纯空格、超长字符串等）
- [ ] 8.2 编写 `test/unit/extensions/list_ext_test.dart`：空列表、单元素、重复键等边界值测试
- [ ] 8.3 编写 `test/unit/extensions/datetime_ext_test.dart`：跨日边界、格式补零等边界值测试

## 9. 工具类

- [ ] 9.1 实现 `lib/src/utils/debouncer.dart`：`Debouncer`（delay、call、cancel、dispose），基于 `dart:async` Timer
- [ ] 9.2 实现 `lib/src/utils/throttle.dart`：`Throttle`（interval、call、dispose），基于时间戳判断
- [ ] 9.3 实现 `lib/src/utils/event_bus.dart`：`EventBus`（on\<T\>、emit、dispose），基于 `StreamController.broadcast()`

## 10. 工具类：测试

- [ ] 10.1 编写 `test/unit/debouncer_test.dart`：使用 `fake_async` 验证延迟执行、合并调用、cancel、dispose
- [ ] 10.2 编写 `test/unit/throttle_test.dart`：使用 `fake_async` 验证首次立即执行、间隔内忽略、间隔后恢复
- [ ] 10.3 编写 `test/unit/event_bus_test.dart`：验证类型过滤、多订阅者、dispose 后 stream 完成

## 11. 常量

- [ ] 11.1 实现 `lib/src/constants/app_constants.dart`：`AppConstants`（connectTimeout、receiveTimeout、defaultPageSize、maxRetryCount）
- [ ] 11.2 实现 `lib/src/constants/regex_patterns.dart`：`RegexPatterns`（email、phone、idCard、password）

## 12. 常量：测试

- [ ] 12.1 编写 `test/unit/constants/regex_patterns_test.dart`：每个正则含合法 / 非法输入测试用例

## 13. Barrel 导出与收尾

- [ ] 13.1 更新 `lib/flutter_framework_base.dart`，导出所有公共 API（domain、data、presentation、extensions、utils、constants）
- [ ] 13.2 更新 `pubspec.yaml` 的 `description` 字段为有意义的描述
- [ ] 13.3 运行 `flutter test` 确认所有测试通过，无编译错误
- [ ] 13.4 运行 `flutter analyze` 确认无 lint 警告
- [ ] 13.5 检查测试覆盖率报告，确认 > 80%
