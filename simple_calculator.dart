import 'dart:io';

double? calculate(double a, String operator, double b) {
  switch (operator) {
    case '+':
      return a + b;
    case '-':
      return a - b;
    case '*':
      return a * b;
    case '/':
      if (b == 0) {
        return null;
      }
      return a / b;
    default:
      throw ArgumentError('Invalid operator: $operator');
  }
}

double? readNumber(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync();
    if (input == null) {
      return null;
    }
    final value = double.tryParse(input.trim());
    if (value != null) {
      return value;
    }
    print('Invalid number. Please try again.');
  }
}

String? readOperator() {
  const validOperators = ['+', '-', '*', '/'];
  while (true) {
    stdout.write('Enter operator (+, -, *, /): ');
    final input = stdin.readLineSync();
    if (input == null) {
      return null;
    }
    final op = input.trim();
    if (validOperators.contains(op)) {
      return op;
    }
    print('Invalid operator. Please choose +, -, *, or /.');
  }
}

String formatNumber(double value) {
  if (value.isFinite && value == value.roundToDouble()) {
    return value.toInt().toString();
  }
  return value.toString();
}

void main() {
  print('=== Simple Dart Calculator ===');

  while (true) {
    final num1 = readNumber('Enter first number: ');
    if (num1 == null) break;

    final operator = readOperator();
    if (operator == null) break;

    final num2 = readNumber('Enter second number: ');
    if (num2 == null) break;

    final result = calculate(num1, operator, num2);
    if (result == null) {
      print('Error: Division by zero is not allowed.');
    } else {
      print(
        'Result: ${formatNumber(num1)} $operator ${formatNumber(num2)} = ${formatNumber(result)}',
      );
    }

    stdout.write('Do you want to calculate again? (y/n): ');
    final again = stdin.readLineSync()?.trim().toLowerCase();
    if (again != 'y' && again != 'yes') {
      print('Goodbye!');
      break;
    }
  }
}
