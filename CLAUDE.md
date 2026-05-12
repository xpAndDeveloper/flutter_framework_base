# flutter_framework_base — 模块知识库

## 启动时必须执行

**进入此目录时，立即读取：**
1. `AGENTS.md` — 当前身份（基础工具工程师）与工作边界
2. `.claude/desc/api.md` — 公共 API 约定
3. `.claude/desc/structure.md` — 目录结构与依赖

---

## 模块职责

本模块是整个框架的**最底层基础设施**，不依赖任何其他框架模块。  
所有其他模块均依赖本模块，因此本模块的公共 API 必须保持**高度稳定**。

**职责范围：**
- 基础类型：`Result<T>`、`AppException` 体系
- 基类：`BaseWidget`、`BaseController`、`BaseViewModel`
- Dart 扩展：`StringExt`、`ListExt`、`DateTimeExt` 等
- 工具类：`Logger`、`EventBus`、`Debouncer`、`Throttle`
- 常量：`AppConstants`、`RegexPatterns`

**不属于本模块的内容：**
- 网络请求（→ network）
- 本地存储（→ storage）
- UI 组件（→ ui）
- 路由/DI（→ core）

---

## 知识库索引

| 文档 | 内容 |
|------|------|
| [公共 API 约定](.claude/desc/api.md) | Result 类型、AppException 体系、Logger 接口、BaseController 基类约定 |
| [目录结构与依赖](.claude/desc/structure.md) | 目录结构、pubspec 依赖、设计决策记录 |
