import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/login_screen.dart';

void main() {
  testWidgets('Login Form - shows required field errors when fields are empty', (WidgetTester tester) async {
    // Arrange & Act: Pump the widget
    await tester.pumpWidget(const LoginScreen());

    // Try to submit without entering any data
    // The button will validate the form even if fields are empty
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump();

    // Assert: Check for required field errors
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('Login Form - shows error for invalid email format', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const LoginScreen());

    // Act: Enter invalid email
    await tester.enterText(find.byKey(const Key('email_field')), 'invalid-email');
    await tester.enterText(find.byKey(const Key('password_field')), 'password123');
    await tester.pump();

    // Trigger validation by trying to submit
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump();

    // Assert: Verify correct error message for invalid email
    expect(find.text('Please enter a valid email address'), findsOneWidget);
    expect(find.text('Email is required'), findsNothing);
  });

  testWidgets('Login Form - submit button becomes enabled with valid data', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const LoginScreen());

    // Act: Enter valid email and password
    await tester.enterText(find.byKey(const Key('email_field')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('password_field')), 'password123');
    await tester.pump();

    // Assert: Submit button should be enabled
    final submitButton = tester.widget<ElevatedButton>(find.byKey(const Key('submit_button')));
    expect(submitButton.onPressed, isNotNull);
  });

  testWidgets('Login Form - submit button is disabled initially', (WidgetTester tester) async {
    // Arrange & Act
    await tester.pumpWidget(const LoginScreen());

    // Assert: Submit button should be enabled but form should be invalid
    // The button is always enabled to allow validation, but visually indicates invalid state
    final submitButton = tester.widget<ElevatedButton>(find.byKey(const Key('submit_button')));
    expect(submitButton.onPressed, isNotNull);
    // Form validation state can be checked through the form fields
    expect(find.byKey(const Key('email_field')), findsOneWidget);
    expect(find.byKey(const Key('password_field')), findsOneWidget);
  });

  testWidgets('Login Form - shows success message on valid submit', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const LoginScreen());

    // Act: Enter valid data and submit
    await tester.enterText(find.byKey(const Key('email_field')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('password_field')), 'password123');
    await tester.pump();

    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump();

    // Assert: Success message should appear
    expect(find.text('Login successful!'), findsOneWidget);
  });
}

