import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:testing/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Sign-In Flow Integration Test', () {
    testWidgets('complete sign-in flow from login to home screen', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Navigate to login screen from home
      await tester.tap(find.byIcon(Icons.login));
      await tester.pumpAndSettle();

      // Verify we're on the login screen
      expect(find.text('Login'), findsOneWidget);
      expect(find.byKey(const Key('email_field')), findsOneWidget);
      expect(find.byKey(const Key('password_field')), findsOneWidget);

      // Fill email field
      await tester.enterText(
        find.byKey(const Key('email_field')),
        'test@example.com',
      );

      // Fill password field
      await tester.enterText(
        find.byKey(const Key('password_field')),
        'password123',
      );

      await tester.pump();

      // Tap sign-in button
      await tester.tap(find.byKey(const Key('submit_button')));
      await tester.pumpAndSettle();

      // Verify navigation to home screen
      // Note: In a real app, you would verify the home screen widget is present
      // For this example, we verify the login success message appears
      expect(find.text('Login successful!'), findsOneWidget);
    });
  });
}

