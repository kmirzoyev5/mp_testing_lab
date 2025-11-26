import 'package:flutter_test/flutter_test.dart';
import 'package:testing/auth_service.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'auth_service_test.mocks.dart';

@GenerateMocks([AuthService])
void main() {
  group('AuthLogic with Mocked AuthService', () {
    late MockAuthService mockAuthService;
    late AuthLogic authLogic;

    setUp(() {
      // Arrange: Create mock service and auth logic instance
      mockAuthService = MockAuthService();
      authLogic = AuthLogic(mockAuthService);
    });

    test('should return success when signIn succeeds', () async {
      // Arrange: Mock successful signIn response
      when(mockAuthService.signIn('test@example.com', 'password123'))
          .thenAnswer((_) async => AuthResult.success('user123'));

      // Act: Call login method
      final result = await authLogic.login('test@example.com', 'password123');

      // Assert: Verify success result and that mock was called
      expect(result.success, isTrue);
      expect(result.userId, equals('user123'));
      expect(result.errorMessage, isNull);
      verify(mockAuthService.signIn('test@example.com', 'password123')).called(1);
    });

    test('should return failure when signIn fails', () async {
      // Arrange: Mock failed signIn response
      when(mockAuthService.signIn('test@example.com', 'wrongpassword'))
          .thenAnswer((_) async => AuthResult.failure('Invalid credentials'));

      // Act: Call login method
      final result = await authLogic.login('test@example.com', 'wrongpassword');

      // Assert: Verify failure result and proper error handling
      expect(result.success, isFalse);
      expect(result.userId, isNull);
      expect(result.errorMessage, equals('Invalid credentials'));
      verify(mockAuthService.signIn('test@example.com', 'wrongpassword')).called(1);
    });

    test('should handle empty email and password', () async {
      // Act: Call login with empty credentials
      final result = await authLogic.login('', '');

      // Assert: Should return failure without calling authService
      expect(result.success, isFalse);
      expect(result.errorMessage, equals('Email and password are required'));
      verifyNever(mockAuthService.signIn(any, any));
    });

    test('should handle exceptions from authService', () async {
      // Arrange: Mock exception from signIn
      when(mockAuthService.signIn('test@example.com', 'password123'))
          .thenThrow(Exception('Network error'));

      // Act: Call login method
      final result = await authLogic.login('test@example.com', 'password123');

      // Assert: Verify proper error handling
      expect(result.success, isFalse);
      expect(result.errorMessage, contains('An error occurred'));
      verify(mockAuthService.signIn('test@example.com', 'password123')).called(1);
    });
  });
}

