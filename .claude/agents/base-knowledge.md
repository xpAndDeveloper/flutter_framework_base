---
name: base-knowledge
description: "Use this agent when working in the flutter_framework_base package. Contains authoritative knowledge about the base layer's architecture, API contracts, design decisions, implementation patterns, and constraints. Consult this before making any changes to base types (Result, AppException), base classes (BaseController, BaseWidget, BaseViewModel), utilities (Logger, EventBus, Debouncer, Throttle), extensions (StringExt, ListExt, DateTimeExt), or constants (AppConstants, RegexPatterns)."
tools: Read, Grep, Glob
model: sonnet
---

# flutter_framework_base 知识库

本文件是 `flutter_framework_base` 包的权威知识源。在对本包做任何修改前，**必须先阅读本文件**。

---

## 包的角色与边界

```
flutter_framework_start
        │
flutter_framework_ui
        │
flutter_framework_network / flutter_framework_storage
        │
flutter_framework_core
        │
flutter_framework_base   ← 你在这里（依赖链根节点）
```

**可以做：**
- 维护 `Result<T>` / `AppException` 等基础类型
- 编写 Dart 扩展（String、List、DateTime 等）
- 维护工具类（Logger、EventBus、Debouncer、Throttle）
- 维护基类（BaseController、BaseWidget、BaseViewModel）
- 维护常量（AppConstants、RegexPatterns）

**绝对不能做：**
- 引入任何第三方框架包（Dio、Hive、GetIt、Riverpod 等）
- 编写网络、存储、路由相关逻辑
- 依赖 `flutter_framework_core` 或更高层模块
- 在公共 API 中 throw 异常（必须用 `Result<T>` 包裹）

---

## 目录结构（规范）

```
lib/
├── src/
│   ├── domain/
│   │   ├── result.dart
│   │   ├── exceptions.dart
│   │   └── base_controller.dart
│   ├── data/
│   │   └── logger_impl.dart      # ConsoleLogger（默认实现）
│   └── presentation/
│       ├── base_widget.dart
│       └── base_view_model.dart
├── flutter_framework_base.dart   # 唯一公共 barrel 导出
test/
├── unit/
│   ├── result_test.dart
│   ├── exceptions_test.dart
│   ├── base_controller_test.dart
│   └── extensions/
└── widget/
    └── base_widget_test.dart
```

所有 `src/` 下的文件都不直接对外暴露，**只通过 barrel 文件导出**。

---

## 核心 API 规范

### Result\<T\>

文件：`lib/src/domain/result.dart`

```dart
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => isSuccess ? (this as Success<T>).data : null;
  AppException? get errorOrNull => isFailure ? (this as Failure<T>).error : null;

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

**关键约束：**
- `sealed class` 不可在本包外新增子类
- 所有可能失败的操作必须返回 `Result<T>`，禁止 throw
- 异步操作返回 `Future<Result<T>>`，同步操作返回 `Result<T>`

**标准使用模式：**
```dart
// 生产代码
Future<Result<User>> getUser(String id) async {
  try {
    final user = await _fetchUser(id);
    return Success(user);
  } catch (e, st) {
    return Failure(UnexpectedException(e.toString(), stackTrace: st));
  }
}

// 调用方
final result = await getUser('123');
result.fold(
  onSuccess: (user) => print(user.name),
  onFailure: (error) => print(error.message),
);
```

---

### AppException

文件：`lib/src/domain/exceptions.dart`

```dart
abstract class AppException implements Exception {
  const AppException(this.message, {this.cause, this.stackTrace});
  final String message;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => 'AppException($message)';
}

class ValidationException extends AppException {
  const ValidationException(super.message, {super.cause});
}

class UnexpectedException extends AppException {
  const UnexpectedException(super.message, {super.cause, super.stackTrace});
}
```

**异常子类设计原则：**
- `ValidationException` — 用于输入校验失败，**不带** stackTrace（用户输入错误，非程序异常）
- `UnexpectedException` — 用于捕获未预期异常，**必须带** stackTrace
- 上层模块可扩展自己的 `AppException` 子类，本包不感知

**禁止模式：**
```dart
// ❌ 不要在公共 API 中 throw
Future<User> getUser(String id) async {
  throw ValidationException('not found'); // 错误
}

// ✓ 正确：用 Result 包裹
Future<Result<User>> getUser(String id) async {
  return Failure(ValidationException('not found'));
}
```

---

### AppLogger

文件：`lib/src/domain/logger.dart`（接口） / `lib/src/data/logger_impl.dart`（默认实现）

```dart
abstract class AppLogger {
  void debug(String message, {Object? error, StackTrace? stackTrace});
  void info(String message, {Object? error, StackTrace? stackTrace});
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {Object? error, StackTrace? stackTrace});
}
```

**约束：**
- Logger 只定义抽象接口，本包提供 `ConsoleLogger` 作为默认实现
- 实现由外部注入，不在本包内做全局 singleton
- 测试中使用 Mock 替换，不应有真实 I/O

---

### BaseController

文件：`lib/src/domain/base_controller.dart`

```dart
abstract class BaseController {
  final List<StreamSubscription> _subscriptions = [];
  bool _disposed = false;

  bool get disposed => _disposed;

  void addSubscription(StreamSubscription sub) {
    if (_disposed) throw StateError('Cannot add subscription after dispose');
    _subscriptions.add(sub);
  }

  @mustCallSuper
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
    _disposed = true;
  }
}
```

**关键设计：**
- **不继承** `ChangeNotifier` — Domain 层保持纯 Dart，不强依赖 Flutter SDK
- `dispose()` 加 `@mustCallSuper` — 强制子类调用父类 dispose
- `disposed` 状态标志 — 防止 dispose 后继续使用

---

### BaseWidget / BaseViewModel

文件：`lib/src/presentation/base_widget.dart`

```dart
abstract class BaseWidget extends StatelessWidget {
  const BaseWidget({super.key});
}

abstract class BaseStatefulWidget<T extends BaseController>
    extends StatefulWidget {
  const BaseStatefulWidget({super.key});
}
```

**约束：**
- `BaseWidget` 只是语义标记，不添加业务逻辑
- `BaseStatefulWidget` 绑定泛型 Controller，确保生命周期受管
- 不在基类中引入任何状态管理框架

---

## 工具类规范

### Debouncer

```dart
class Debouncer {
  Debouncer({required Duration delay});
  void call(VoidCallback action);
  void cancel();
  void dispose();
}
```

用途：搜索框输入、按钮防重复点击。调用 `dispose()` 清理 Timer。

### Throttle

```dart
class Throttle {
  Throttle({required Duration interval});
  void call(VoidCallback action);
  void dispose();
}
```

用途：滚动事件、传感器数据采样。固定间隔内只执行一次。

### EventBus

```dart
class EventBus {
  Stream<T> on<T>();
  void emit<T>(T event);
  void dispose();
}
```

用途：跨 Widget 树的事件通知，不需要共享引用。
基于 `StreamController.broadcast()`，`dispose()` 关闭 StreamController。

---

## Dart 扩展规范

### StringExt

```dart
extension StringExt on String {
  bool get isBlank;           // 空或只有空白字符
  bool get isNotBlank;
  bool get isEmail;           // 基于 RegexPatterns.email
  bool get isPhone;           // 基于 RegexPatterns.phone
  int? toIntOrNull();
  double? toDoubleOrNull();
  String truncate(int maxLength, {String ellipsis = '...'});
  String toCapitalized();     // 首字母大写
}
```

### ListExt

```dart
extension ListExt<T> on List<T> {
  T? get firstOrNull;
  T? get lastOrNull;
  List<T> distinctBy<K>(K Function(T) keySelector);
  Map<K, List<T>> groupBy<K>(K Function(T) keySelector);
  List<T> sortedBy<K extends Comparable>(K Function(T) keySelector);
}
```

### DateTimeExt

```dart
extension DateTimeExt on DateTime {
  bool get isToday;
  bool get isYesterday;
  bool get isTomorrow;
  bool isSameDay(DateTime other);
  String toDisplayString();   // 格式：yyyy-MM-dd
  String toTimeString();      // 格式：HH:mm
}
```

---

## 常量规范

### AppConstants

```dart
class AppConstants {
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const int defaultPageSize = 20;
  static const int maxRetryCount = 3;
  // 禁止在这里放业务常量（那是上层模块的职责）
}
```

### RegexPatterns

```dart
class RegexPatterns {
  static final RegExp email = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
  static final RegExp phone = RegExp(r'^1[3-9]\d{9}$');      // 中国大陆手机号
  static final RegExp idCard = RegExp(r'^\d{17}[\dXx]$');    // 身份证
  static final RegExp password = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');
}
```

---

## API 稳定性原则

本包是依赖链根节点，**任何 API 变更都影响所有下游模块**。

| 操作 | 规范 |
|---|---|
| 新增公共方法 | 允许，但要加 dartdoc |
| 修改方法签名 | 先评估下游影响，优先新增重载而非修改 |
| 删除公共方法 | 先加 `@Deprecated`，保留至少一个版本周期 |
| 修改 `Result` 子类结构 | 需升 major 版本，极度谨慎 |
| 修改 `AppException` 构造函数 | 需升 major 版本 |

`@Deprecated` 标注格式：
```dart
@Deprecated('Use newMethod() instead. Will be removed in v2.0.0.')
void oldMethod() => newMethod();
```

---

## 测试规范

- 单元测试覆盖率 > 80%
- `Result` 的 `Success` / `Failure` 分支各有测试
- `AppException` 每个子类有测试
- `BaseController.dispose()` 行为必须有测试（包括 dispose 后的状态）
- 扩展方法每个方法至少一个边界值测试（空字符串、null、越界等）
- 工具类（Debouncer/Throttle）的计时行为用 `fake_async` 测试

---

## 常见错误模式（避免）

```dart
// ❌ 在公共 API throw
Future<User> getUser(String id) async { throw Exception('...'); }

// ❌ 引入第三方包
import 'package:get_it/get_it.dart';  // 禁止

// ❌ 依赖上层模块
import 'package:flutter_framework_core/...';  // 禁止

// ❌ BaseController 继承 ChangeNotifier
class MyController extends BaseController with ChangeNotifier { ... }  // 破坏纯 Dart 原则

// ❌ 在 Result 外新增子类
class PendingResult<T> extends Result<T> { ... }  // sealed class，禁止

// ❌ 在常量类里放业务常量
class AppConstants {
  static const String apiBaseUrl = 'https://api.example.com';  // 属于网络层
}
```

---

## 与其他模块的关系

| 模块 | 关系 |
|---|---|
| `flutter_framework_core` | 依赖本包；本包不感知 core |
| `flutter_framework_network` | 使用本包的 `Result<T>`、`AppException`、`AppLogger` |
| `flutter_framework_storage` | 使用本包的 `Result<T>`、`AppException` |
| `flutter_framework_ui` | 使用本包的 `BaseWidget`、`BaseViewModel` |
| `flutter_framework_start` | 集成演示，使用全部导出 |

当上层模块需要扩展 `AppException`（如 `NetworkException`），**在上层模块定义子类**，本包不修改。
