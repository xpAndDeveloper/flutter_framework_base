## Context

`flutter_framework_base` 是整个框架的依赖根节点，当前包体为空（仅有空 barrel 文件）。本次设计覆盖所有需要从零实现的基础组件，目标是建立一套稳定、可测试、无第三方依赖的基础设施层。

框架依赖方向：
```
flutter_framework_start
        ↑
flutter_framework_ui
        ↑
flutter_framework_network  flutter_framework_storage
        ↑                          ↑
        └──── flutter_framework_core ────┘
                       ↑
          flutter_framework_base  ← 本包
```

约束：
- Dart SDK `^3.8.1`，严格 null safety
- 无任何第三方依赖（无 Dio、Hive、GetIt 等）
- 公共 API 必须保持高度稳定（影响所有 5 个下游模块）

## Goals / Non-Goals

**Goals:**
- 实现 `Result<T>` sealed class，提供类型安全的错误处理机制
- 实现 `AppException` 层次体系，统一异常结构
- 定义 `AppLogger` 抽象接口 + `ConsoleLogger` 默认实现
- 实现 `BaseController`，管理 StreamSubscription 生命周期
- 实现表示层基类：`BaseWidget`、`BaseStatefulWidget`、`BaseViewModel`
- 实现 Dart 扩展方法：`StringExt`、`ListExt`、`DateTimeExt`
- 实现工具类：`Debouncer`、`Throttle`、`EventBus`
- 实现常量：`AppConstants`、`RegexPatterns`
- 建立完整 barrel 导出，单元测试覆盖率 > 80%

**Non-Goals:**
- 网络请求、本地存储、路由逻辑（属于上层模块）
- 引入任何状态管理框架（Riverpod、BLoC 等）
- 提供 DI 容器（属于 core 层）
- 实现 UI 组件库（属于 ui 层）
- `Result` 以外的 monadic 操作（`map`/`flatMap` 等，避免过度设计）

## Decisions

### 1. Result\<T\> 使用 sealed class（Dart 3）

**选择**：`sealed class Result<T>` + `final class Success<T>` + `final class Failure<T>`

**理由**：
- Dart 3 sealed class 在 `switch` 表达式中提供编译期穷举检查，遗漏处理路径会报错
- 比 `Either<L, R>`（来自 dartz）更符合 Dart 惯用风格，无需引入第三方包
- 比继承 + `is` 检查更安全，IDE 补全更友好

**放弃的方案**：
- `Either<L, R>`：需要引入 dartz，增加依赖；函数式风格对 Flutter 团队学习成本较高
- `throw / try-catch`：错误路径不在类型系统中体现，调用方可能遗漏处理

**API 仅暴露 `fold`，不提供 `map`/`flatMap`**：
- 避免过度设计，base 层保持最小接口
- 链式操作可在上层模块按需扩展（extension method on Result）

---

### 2. AppException 使用抽象类而非 sealed class

**选择**：`abstract class AppException implements Exception`

**理由**：
- 上层模块（network、storage）需要扩展自己的异常子类（`NetworkException`、`StorageException`）
- 使用 sealed class 会阻止外部新增子类，不符合扩展需求
- 实现 `Exception`（非 `Error`）：`Exception` 用于可恢复业务错误，`Error` 用于不可恢复程序错误

**放弃的方案**：
- sealed class：无法在本包外扩展子类，限制上层模块

---

### 3. Logger 定义为抽象接口，实现外部注入

**选择**：`abstract class AppLogger` 接口 + `ConsoleLogger` 默认实现（不自动注册）

**理由**：
- 各环境（开发/生产/测试）可注入不同实现
- 测试中可以 Mock，不产生真实 I/O 副作用
- 本包不做全局 singleton，避免隐式全局状态

**ConsoleLogger**：使用 `dart:developer` 的 `log()` 函数，非 `print()`，支持 DevTools 过滤。

---

### 4. BaseController 不继承 ChangeNotifier

**选择**：纯 Dart 抽象类，手动管理 `StreamSubscription` 列表

**理由**：
- Domain 层不应强依赖 Flutter SDK（`ChangeNotifier` 在 `package:flutter/foundation.dart`）
- 保持 `BaseController` 可在纯 Dart 环境（如后端 CLI 工具）复用
- `ChangeNotifier` 的通知机制与 `StreamSubscription` 生命周期是两个正交概念，不应混合

---

### 5. EventBus 基于 StreamController.broadcast()

**选择**：单一 `StreamController<dynamic>.broadcast()` + 泛型过滤

```dart
Stream<T> on<T>() => _controller.stream.whereType<T>();
```

**理由**：
- 无需外部依赖，纯 Dart Stream 实现
- `whereType<T>()` 提供类型安全的事件订阅
- `broadcast()` 允许多个监听者

**放弃的方案**：
- 每种事件类型独立 StreamController：内存占用高，动态类型注册复杂
- 依赖外部 EventBus 包：违反无第三方依赖约束

---

### 6. Debouncer / Throttle 基于 dart:async Timer

**选择**：使用 `dart:async` 的 `Timer` 实现，不依赖任何框架

**Debouncer**：每次调用取消前一个 Timer，重新计时。
**Throttle**：记录上次执行时间，间隔未到则忽略调用。

测试使用 `package:fake_async` 控制时间，避免真实等待。

---

### 7. 目录结构遵循 Clean Architecture 分层

```
lib/src/
├── domain/        # 纯 Dart：Result, AppException, BaseController, Logger 接口
├── data/          # 依赖 dart:developer：ConsoleLogger
└── presentation/  # 依赖 Flutter SDK：BaseWidget, BaseViewModel
```

**理由**：与上层模块保持一致的分层约定，方便 AI Agent 和团队成员快速定位文件。

## Risks / Trade-offs

- **Result 无 map/flatMap** → 上层模块需要嵌套 `fold`，代码稍冗余。缓解：可在上层模块通过 extension 按需添加，不污染 base 层 API。

- **Logger 无全局单例** → 每个使用方需自行持有 logger 引用，略显繁琐。缓解：core 层通过 DI 容器注入，上层代码无感知。

- **EventBus 使用 dynamic stream** → 类型错误在运行时才暴露。缓解：`whereType<T>()` 已提供编译期类型约束，事件类强类型定义即可规避大部分问题。

- **API 变更成本高** → 本包被所有下游依赖，任何破坏性变更都需要同步修改 5 个包。缓解：严格遵循「新增优于修改」原则，废弃用 `@Deprecated` 过渡。
