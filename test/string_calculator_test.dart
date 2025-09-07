import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator_new/string_calculator.dart';


void main() {
  group('StringCalculator', () {
    test('should return 0 for empty string', () {
      expect(StringCalculator.add(''), equals(0));
    });

    test('should return the number itself for single number', () {
      expect(StringCalculator.add('1'), equals(1));
    });

    test('should return sum of two numbers', () {
      expect(StringCalculator.add('1,5'), equals(6));
    });

    test('should handle any amount of numbers', () {
      expect(StringCalculator.add('1,2,3,4,5'), equals(15));
    });

    test('should handle new lines between numbers', () {
      expect(StringCalculator.add('1\n2,3'), equals(6));
    });

    test('should support custom delimiters', () {
      expect(StringCalculator.add('//;\n1;2'), equals(3));
    });

    test('should throw exception for negative numbers', () {
      expect(() => StringCalculator.add('-1,2'), 
          throwsA(predicate((e) => e is FormatException && e.message.contains('negative numbers not allowed: -1'))));
    });

    test('should show all negative numbers in exception message', () {
      expect(() => StringCalculator.add('-1,-2,3,-4'), 
          throwsA(predicate((e) => e is FormatException && e.message.contains('negative numbers not allowed: -1, -2, -4'))));
    });

    test('should handle multiple custom delimiters of varying lengths', () {
      expect(StringCalculator.add('//[***]\n1***2***3'), equals(6));
    });
    test('should handle multiple custom delimiters', () {
      expect(StringCalculator.add('//[*][%]\n1*2%3'), equals(6));
    });
  });
}