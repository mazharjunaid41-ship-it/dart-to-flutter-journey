import 'dart:io';

void main() {
  // 1. 1st number
  stdout.write('Enter 1st number: ');
  String? input1 = stdin.readLineSync();
  int num1 = int.parse(input1!);

  // 2. 2nd number
  stdout.write('Enter 2nd number : ');
  String? input2 = stdin.readLineSync();
  int num2 = int.parse(input2!);

  // 3. Operation
  stdout.write('Operation select karein (+, -, *): ');
  String? op = stdin.readLineSync();

  // 4. Calculation aur Output
  if (op == '+') {
    print('Result: ${num1 + num2}');
  } else if (op == '-') {
    print('Result: ${num1 - num2}');
  } else if (op == '*') {
    print('Result: ${num1 * num2}');
  } else {
    print('Invalid operation! Please select +, -, or *.');
  }
}
