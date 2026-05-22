# flutter_framework_base

Flutter 框架体系的**最底层基础设施**包。所有其他框架模块均依赖本包，本包不依赖任何其他框架模块。

## 接入

```yaml
dependencies:
  flutter_framework_base:
    git:
      url: git@kong:xpAndDeveloper/flutter_framework_base.git
      ref: v1.0.0
```

---

## 模块定位

```
flutter_framework_start        ← 集成演示层
        │
flutter_framework_ui           ← UI 组件层
        │
flutter_framework_network      ← 网络层
flutter_framework_storage      ← 存储层
        │
flutter_framework_core         ← 核心层（DI / 路由 / 生命周期）
        │
flutter_framework_base         ← 基础设施层（本包）
```

依赖方向单向向下，本包处于依赖链的根节点，**不可依赖任何上层模块**。

---

## 架构方案

### 目录结构

```
lib/
├── src/
│   ├── domain/
│   │   ├── result.dart           # Result<T> sealed class
│   │   ├── exceptions.dart       # AppException 体系
│   │   └── base_controller.dart  # BaseController 基类
│   ├── data/
│   │   └── logger_impl.dart      # AppLogger 默认实现（ConsoleLogger）
│   └── presentation/
│       ├── base_widget.dart      # BaseWidget / BaseStatefulWidget
│       └── base_view_model.dart  # BaseViewModel
├── flutter_framework_base.dart   # 统一 barrel 导出（唯一公共入口）
test/
├── unit/
│   ├── result_test.dart
│   ├── exceptions_test.dart
│   ├── base_controller_test.dart
│   └── extensions/
│       ├── string_ext_test.dart
│       ├── list_ext_test.dart
│       └── datetime_ext_test.dart
└── widget/
    └── base_widget_test.dart
```

### 核心类型

#### Result\<T\> — 显式错误处理

```dart
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull;
  AppException? get errorOrNull;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(AppException error) onFailure,
  });
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final AppException error;
}
```

所有可能失败的操作**必须**返回 `Result<T>`，禁止直接 throw。

#### AppException — 异常体系

```
AppException (abstract)
├── ValidationException      # 数据校验失败
└── UnexpectedException      # 未预期的系统异常（带 stackTrace）
    （上层模块可扩展子类，本包不感知）
```

#### AppLogger — 日志接口

```dart
abstract class AppLogger {
  void debug(String message, {Object? error, StackTrace? stackTrace});
  void info(String message, {Object? error, StackTrace? stackTrace});
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {Object? error, StackTrace? stackTrace});
}
```

Logger 只定义接口，实现由外部注入，支持在测试中 Mock。

#### BaseController — 资源生命周期管理

```dart
abstract class BaseController {
  void addSubscription(StreamSubscription sub);

  @mustCallSuper
  void dispose();   // 自动取消所有 StreamSubscription
}
```

强制子类调用 `dispose()`，防止 Stream 泄漏。不继承 `ChangeNotifier`，保持 Domain 层纯 Dart。

### 工具类

| 类 | 职责 |
|---|---|
| `Debouncer` | 防抖：延迟执行，期间重复调用重置计时 |
| `Throttle` | 节流：固定间隔内只执行一次 |
| `EventBus` | 基于 Stream 的跨组件事件总线 |

### Dart 扩展

| 扩展 | 目标类型 | 示例能力 |
|---|---|---|
| `StringExt` | `String` | `isEmail`、`isNotBlank`、`toInt`、`truncate` |
| `ListExt` | `List<T>` | `firstOrNull`、`groupBy`、`distinctBy` |
| `DateTimeExt` | `DateTime` | `isToday`、`isSameDay`、`toDisplayString` |

### 常量

| 常量类 | 内容 |
|---|---|
| `AppConstants` | 通用超时时长、分页默认值、格式化字符串等 |
| `RegexPatterns` | 邮箱、手机号、身份证等常用正则表达式 |

---

## 设计决策

| 决策 | 原因 |
|---|---|
| `sealed class` 实现 Result | Dart 3 特性，编译期穷举检查，比 `Either` 更符合 Dart 惯用风格 |
| `AppException implements Exception` | `Exception` 用于可恢复的业务错误，`Error` 用于不可恢复的程序错误 |
| Logger 定义为抽象接口 | 开发/生产/测试环境切换不同实现，测试时可 Mock |
| `BaseController` 不继承 `ChangeNotifier` | Domain 层保持纯 Dart，不强依赖 Flutter SDK |
| 禁止引入第三方框架包 | 保证最大兼容性，降低下游模块的间接依赖风险 |
| 公共 API 不 throw，只返回 Result | 调用方可以静态分析错误路径，不遗漏处理 |

---

## API 稳定性约定

本包是整个框架的根节点，**API 变更成本极高**。

- 优先通过**新增方法**而非修改签名来扩展功能
- 废弃旧 API 必须加 `@Deprecated` 注解并说明迁移路径
- `Result<T>` 和 `AppException` 的子类结构变更需升 major 版本
- 破坏性变更前必须评估对所有下游模块的影响

---

## 测试要求

- 单元测试覆盖率 > 80%
- `Result` / `AppException` 每个分支都有测试用例
- 扩展方法每个方法至少一个边界值测试
- `BaseController` 的 dispose 行为必须有测试验证

---

## 依赖

```yaml
dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

本包**不引入任何第三方框架包**（无 Dio、Hive、GetIt 等）。
