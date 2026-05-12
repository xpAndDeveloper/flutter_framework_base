## Why

`flutter_framework_base` 是整个框架依赖链的根节点，当前仅有规范文档（CLAUDE.md / README.md），没有任何可运行代码。所有下游模块（core、network、storage、ui、start）无法依赖一个空包，必须先完成本层实现才能推进整个框架体系的建设。

## What Changes

- 新增 `Result<T>` sealed class 及 `Success<T>` / `Failure<T>` 实现
- 新增 `AppException` 抽象类及 `ValidationException`、`UnexpectedException` 子类
- 新增 `AppLogger` 抽象接口及 `ConsoleLogger` 默认实现
- 新增 `BaseController` 基类（含 StreamSubscription 生命周期管理）
- 新增 `BaseWidget` / `BaseStatefulWidget` / `BaseViewModel` 基类
- 新增 Dart 扩展：`StringExt`、`ListExt`、`DateTimeExt`
- 新增工具类：`Debouncer`、`Throttle`、`EventBus`
- 新增常量：`AppConstants`、`RegexPatterns`
- 建立 `flutter_framework_base.dart` barrel 导出文件
- 建立完整单元测试套件（覆盖率目标 > 80%）

所有变更均为**新增**，无破坏性变更（当前包无任何已有公共 API）。

## Capabilities

### New Capabilities

- `result-type`: `Result<T>` sealed class，用于所有可能失败操作的显式错误处理
- `exception-hierarchy`: `AppException` 抽象体系，统一异常类型和错误信息结构
- `logger-interface`: `AppLogger` 抽象接口与 `ConsoleLogger` 默认实现
- `base-controller`: `BaseController` 基类，管理 StreamSubscription 生命周期
- `base-widgets`: `BaseWidget` / `BaseStatefulWidget` / `BaseViewModel` 表示层基类
- `dart-extensions`: `StringExt`、`ListExt`、`DateTimeExt` 扩展方法集合
- `utilities`: `Debouncer`、`Throttle`、`EventBus` 通用工具类
- `constants`: `AppConstants`、`RegexPatterns` 常量定义

### Modified Capabilities

（无，本次为全新实现）

## Impact

- **下游模块**：全部 5 个下游模块（core、network、storage、ui、start）均依赖本包，本次实现为它们提供可用的基础 API，无破坏性变更
- **公共 API**：通过 `flutter_framework_base.dart` 统一导出，`src/` 下所有实现细节不直接对外暴露
- **依赖**：仅使用 Dart/Flutter SDK，无任何第三方依赖引入
- **测试**：新增 `test/unit/` 和 `test/widget/` 测试套件，覆盖所有核心路径
