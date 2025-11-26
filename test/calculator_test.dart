import 'package:flutter_test/flutter_test.dart';
import 'package:testing/calculator.dart';

void main() {
  group('Calculator.add()', () {
    late Calculator calculator;

    setUp(() {
      // Arrange: Create a new Calculator instance before each test
      calculator = Calculator();
    });

    test('should return correct sum for positive numbers', () {
      // Arrange
      const int a = 5;
      const int b = 3;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(8));
    });

    test('should return correct sum for negative numbers', () {
      // Arrange
      const int a = -5;
      const int b = -3;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(-8));
    });

    test('should return correct sum when one number is zero', () {
      // Arrange
      const int a = 10;
      const int b = 0;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(10));
    });

    test('should return zero when both numbers are zero', () {
      // Arrange
      const int a = 0;
      const int b = 0;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(0));
    });

    test('should return correct sum for mixed positive and negative numbers', () {
      // Arrange
      const int a = 10;
      const int b = -3;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(7));
    });

    test('should return correct sum for negative and positive numbers', () {
      // Arrange
      const int a = -10;
      const int b = 15;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(5));
    });

    test('should return correct sum for large positive numbers', () {
      // Arrange
      const int a = 1000000;
      const int b = 2000000;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(3000000));
    });

    test('should return correct sum for large negative numbers', () {
      // Arrange
      const int a = -1000000;
      const int b = -2000000;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, equals(-3000000));
    });
  });
}

