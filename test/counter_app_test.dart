import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/counter_app.dart';

void main() {
  testWidgets('Counter App - initial value should be 0', (WidgetTester tester) async {
    // Arrange & Act: Pump the widget
    await tester.pumpWidget(const CounterApp());

    // Assert: Verify initial counter value is displayed as '0'
    expect(find.text('0'), findsOneWidget);
    expect(find.byKey(const Key('counter_text')), findsOneWidget);
  });

  testWidgets('Counter App - tapping increment button updates value to 1', (WidgetTester tester) async {
    // Arrange: Pump the widget
    await tester.pumpWidget(const CounterApp());

    // Verify initial state
    expect(find.text('0'), findsOneWidget);

    // Act: Simulate tap on increment button
    await tester.tap(find.byKey(const Key('increment_button')));
    await tester.pump(); // Rebuild widget tree after state change

    // Assert: Verify counter text updates to '1'
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNothing);
  });

  testWidgets('Counter App - multiple increments work correctly', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const CounterApp());

    // Act: Tap increment button multiple times
    await tester.tap(find.byKey(const Key('increment_button')));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byKey(const Key('increment_button')));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('increment_button')));
    await tester.pump();

    // Assert: Counter should be 3
    expect(find.text('3'), findsOneWidget);
  });
}

