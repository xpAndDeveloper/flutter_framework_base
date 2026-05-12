# flutter_framework_base — 目录结构、依赖与设计决策

## 目录结构

```
lib/
├── src/
│   ├── domain/
│   │   ├── result.dart
│   │   ├── exceptions.dart
│   │   └── base_controller.dart
│   ├── data/
│   │   └── logger_impl.dart
│   └── presentation/
│       └── base_widget.dart
├── flutter_framework_base.dart     # 统一 barrel 导出
test/
├── unit/
│   ├── result_test.dart
│   └── exceptions_test.dart
└── widget/
    └── base_widget_test.dart
```

## 依赖关系

```yaml
# pubspec.yaml 依赖（仅 Dart/Flutter 官方包）
dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.x
  build_runner: ^2.x
```

**本模块不依赖任何第三方框架包**，保证最大兼容性。

## 设计决策记录

| 决策 | 原因 |
|------|------|
| 使用 `sealed class` 实现 Result | Dart 3 特性，编译期穷举检查，比 Either 更符合 Dart 风格 |
| AppException 实现 Exception 而非 Error | Exception 用于可恢复的业务错误，Error 用于不可恢复的程序错误 |
| Logger 定义为抽象接口 | 允许各环境（开发/生产）切换不同实现，便于测试时 Mock |
| BaseController 不继承 ChangeNotifier | 避免强依赖 Flutter，Domain 层保持纯 Dart |
