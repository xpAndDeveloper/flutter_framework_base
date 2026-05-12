# Proposal: base-foundation

## What
实现 `flutter_framework_base` 模块的基础类型层，为整个框架提供核心基础设施。

## Why
所有其他模块（core/network/storage/ui/start）都依赖本模块。在任何上层模块开始实现之前，必须先稳定本模块的公共 API。

## Scope
- `Result<T>` — 统一的操作结果类型（sealed class）
- `AppException` 体系 — 基类 + ValidationException + UnexpectedException
- `AppLogger` — 日志抽象接口
- `BaseController` — 持有资源的控制器基类，强制 dispose
- 基础 Dart 扩展方法 — StringExt / ListExt / DateTimeExt 常用方法

## Non-Goals
- 不实现 Logger 的具体实现（由外部注入）
- 不实现 EventBus / Debouncer / Throttle（第二轮）
- 不引入任何第三方包
