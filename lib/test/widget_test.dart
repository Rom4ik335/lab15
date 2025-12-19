import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  group('FunctionCalculator Tests', () {
    test('Function calculation is correct', () {
      final calculator = FunctionCalculator();
      expect(calculator.calculate(0), -4);
      expect(calculator.calculate(1), -2);
      expect(calculator.calculate(2), 2);
      expect(calculator.calculate(-1), -4);
    });
  });

  group('Widget Tests', () {
    testWidgets('Check AppBar text', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.text("KN-31: Kozak's last Flutter App"), findsOneWidget);
    });

    testWidgets('Check FloatingActionButton icon', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byIcon(Icons.mouse), findsOneWidget);
    });

    testWidgets('Check counter step via UI', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());


      expect(find.text('Counter: 0'), findsOneWidget);


      await tester.tap(find.byIcon(Icons.mouse));
      await tester.pump();
      expect(find.text('Counter: 3'), findsOneWidget);


      await tester.tap(find.byIcon(Icons.mouse));
      await tester.pump();
      expect(find.text('Counter: 6'), findsOneWidget);
    });
  });
}
