import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_framework_base/flutter_framework_base.dart';

void main() {
  group('ExWidget extensions', () {
    testWidgets('padding adds Padding widget', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('hi').padding(all: 8)),
      );
      expect(find.byType(Padding), findsWidgets);
    });

    testWidgets('paddingAll adds Padding with uniform insets', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('hi').paddingAll(16)),
      );
      final padding = tester.widget<Padding>(find.byType(Padding).first);
      expect(padding.padding, equals(const EdgeInsets.all(16)));
    });

    testWidgets('visible(true) renders child', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('visible').visible(true)),
      );
      expect(find.text('visible'), findsOneWidget);
    });

    testWidgets('visible(false) renders SizedBox.shrink', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('hidden').visible(false)),
      );
      expect(find.text('hidden'), findsNothing);
      expect(find.byType(SizedBox), findsOneWidget);
    });

    testWidgets('clipRRect wraps with ClipRRect', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('clip').clipRRect(all: 8)),
      );
      expect(find.byType(ClipRRect), findsOneWidget);
    });

    testWidgets('expanded wraps with Expanded', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Row(children: [const Text('item').expanded()]),
        ),
      );
      expect(find.byType(Expanded), findsOneWidget);
    });

    testWidgets('safeArea wraps with SafeArea', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('safe').safeArea()),
      );
      expect(find.byType(SafeArea), findsOneWidget);
    });

    testWidgets('backgroundColor wraps with DecoratedBox', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const Text('bg').backgroundColor(Colors.red)),
      );
      expect(find.byType(DecoratedBox), findsOneWidget);
    });
  });

  group('ExListWidget extensions', () {
    testWidgets('toColumn creates Column', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: [const Text('a'), const Text('b')].toColumn(),
        ),
      );
      expect(find.byType(Column), findsOneWidget);
      expect(find.text('a'), findsOneWidget);
      expect(find.text('b'), findsOneWidget);
    });

    testWidgets('toRow creates Row', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: [const Text('x'), const Text('y')].toRow(),
        ),
      );
      expect(find.byType(Row), findsOneWidget);
    });

    testWidgets('toColumn with separator inserts separators', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: [const Text('a'), const Text('b'), const Text('c')]
              .toColumn(separator: const Divider()),
        ),
      );
      expect(find.byType(Divider), findsNWidgets(2));
    });
  });
}
