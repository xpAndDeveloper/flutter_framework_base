import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

// ---------- 测试用具体实现 ----------

/// 具体 BaseWidget 实现
class _ConcreteWidget extends BaseWidget {
  const _ConcreteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

/// 用于静态泛型绑定验证的 Controller
class _SampleController extends BaseController {}

/// 具体 BaseStatefulWidget 实现，泛型绑定到 _SampleController
class _ConcreteStatefulWidget extends BaseStatefulWidget<_SampleController> {
  const _ConcreteStatefulWidget({super.key});

  @override
  State<_ConcreteStatefulWidget> createState() =>
      _ConcreteStatefulWidgetState();
}

class _ConcreteStatefulWidgetState
    extends State<_ConcreteStatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

// ---------- 测试 ----------

void main() {
  group('BaseWidget', () {
    testWidgets('具体 Widget 继承 BaseWidget 后可以 const 构造并渲染', (tester) async {
      const widget = _ConcreteWidget();

      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ));

      expect(find.byType(_ConcreteWidget), findsOneWidget);
    });

    testWidgets('BaseWidget 是 StatelessWidget 的子类', (tester) async {
      const widget = _ConcreteWidget();
      expect(widget, isA<StatelessWidget>());
    });

    testWidgets('const 构造正常（key 可传入）', (tester) async {
      const widget = _ConcreteWidget(key: Key('test'));

      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ));

      expect(find.byKey(const Key('test')), findsOneWidget);
    });
  });

  group('BaseStatefulWidget', () {
    testWidgets('泛型绑定到 BaseController 子类后可正常渲染', (tester) async {
      const widget = _ConcreteStatefulWidget();

      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ));

      expect(find.byType(_ConcreteStatefulWidget), findsOneWidget);
    });

    testWidgets('BaseStatefulWidget 是 StatefulWidget 的子类', (tester) async {
      const widget = _ConcreteStatefulWidget();
      expect(widget, isA<StatefulWidget>());
    });

    testWidgets('const 构造正常（key 可传入）', (tester) async {
      const widget = _ConcreteStatefulWidget(key: Key('stateful-test'));

      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ));

      expect(find.byKey(const Key('stateful-test')), findsOneWidget);
    });

    test('泛型类型参数在静态层面绑定到 BaseController 子类', () {
      // 编译期验证：_ConcreteStatefulWidget 的泛型为 _SampleController
      // 运行时验证类型实例化正常
      const widget = _ConcreteStatefulWidget();
      expect(widget, isA<BaseStatefulWidget<_SampleController>>());
    });
  });
}
