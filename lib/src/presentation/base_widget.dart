import 'package:flutter/widgets.dart';
import 'package:flutter_framework_base/src/domain/base_controller.dart';

/// 无状态 Widget 基类。
///
/// 所有无状态页面/组件建议继承此类，提供统一的基础结构。
///
/// ```dart
/// class HomeWidget extends BaseWidget {
///   const HomeWidget({super.key});
///
///   @override
///   Widget build(BuildContext context) {
///     return const Placeholder();
///   }
/// }
/// ```
abstract class BaseWidget extends StatelessWidget {
  const BaseWidget({super.key});
}

/// 有状态 Widget 基类，泛型绑定 [BaseController] 子类。
///
/// 通过泛型 [T] 在编译期静态绑定控制器类型，确保类型安全。
///
/// ```dart
/// class UserWidget extends BaseStatefulWidget<UserController> {
///   const UserWidget({super.key});
///
///   @override
///   State<UserWidget> createState() => _UserWidgetState();
/// }
/// ```
abstract class BaseStatefulWidget<T extends BaseController>
    extends StatefulWidget {
  const BaseStatefulWidget({super.key});
}
