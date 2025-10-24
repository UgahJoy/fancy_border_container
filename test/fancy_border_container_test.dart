import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_fancy_border_container/fancy_border_container.dart';

void main() {
  group('FancyBorderContainer', () {
    testWidgets('renders child widget correctly', (WidgetTester tester) async {
      const testKey = Key('child');

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(child: Text('Hello', key: testKey)),
          ),
        ),
      );

      expect(find.byKey(testKey), findsOneWidget);
      expect(find.text('Hello'), findsOneWidget);
    });

    testWidgets('applies default gradient when no color or gradient provided', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(child: Text('Gradient Test')),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;

      expect(decoration.gradient, isA<LinearGradient>());
      expect(decoration.color, isNull);
    });

    testWidgets('applies single color when provided', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(
              outterBorderSingleColor: Colors.red,
              child: const Text('Single Color Test'),
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;

      expect(decoration.color, equals(Colors.red));
      expect(decoration.gradient, isNull);
    });

    testWidgets('applies custom outer border radius and padding', (
      WidgetTester tester,
    ) async {
      const radius = BorderRadius.all(Radius.circular(12));
      const padding = EdgeInsets.all(10);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(
              outerBorderRadius: radius,
              outterBorderPadding: padding,
              child: const Text('Radius Test'),
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;

      expect(decoration.borderRadius, equals(radius));
    });

    testWidgets('applies custom content decoration and dimensions', (
      WidgetTester tester,
    ) async {
      const customDecoration = BoxDecoration(color: Colors.blue);
      const width = 300.0;
      const height = 100.0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(
              contentDecoration: customDecoration,
              contentWidth: width,
              contentHeight: height,
              child: const Text('Sized Content'),
            ),
          ),
        ),
      );

      final innerContainerFinder = find
          .descendant(
            of: find.byType(FancyBorderContainer),
            matching: find.byType(Container),
          )
          .last;

      final renderBox = tester.renderObject<RenderBox>(innerContainerFinder);
      final size = renderBox.size;

      final innerContainer = tester.widget<Container>(innerContainerFinder);
      final BoxDecoration decoration =
          innerContainer.decoration! as BoxDecoration;

      expect(decoration.color, equals(Colors.blue));
      expect(size.width, equals(width));
      expect(size.height, equals(height));
    });

    testWidgets('applies gradient when specified explicitly', (
      WidgetTester tester,
    ) async {
      const gradient = LinearGradient(colors: [Colors.red, Colors.orange]);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FancyBorderContainer(
              outterBorderGradient: gradient,
              child: const Text('Gradient Test'),
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;

      expect(decoration.gradient, equals(gradient));
    });
  });
}
