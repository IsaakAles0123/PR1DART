import 'dart:io';
import 'dart:math';

void main() {
  print('Калькулятор на Dart');
  print('Доступные операции:');
  print('+  - Сложение');
  print('-  - Вычитание');
  print('*  - Умножение');
  print('/  - Деление');
  print('~/ - Целочисленное деление');
  print('%  - Остаток от деления');
  print('pow() - Возведение в степень');
  print('==  - Равно');
  print('!=  - Не равно');
  print('>   - Больше');
  print('<   - Меньше');
  print('>=  - Больше или равно');
  print('<=  - Меньше или равно');
  print('&&  - Логическое И');
  print('||  - Логическое ИЛИ');
  print('!   - Логическое НЕ');
  print('\n' + '=' * 40 + '\n');

  while (true) {
    try {
      print('\nВведите операцию (или "stop" для выхода):');
      String? operation = stdin.readLineSync();

      if (operation?.toLowerCase() == 'stop') {
        print('До свидания!');
        break;
      }

      if (operation == '!') {
        handleLogicalNot();
        continue;
      }

      if (operation == '&&' || operation == '||') {
        handleLogicalBinary(operation!);
        continue;
      }

      print('Введите первое число:');
      double? num1 = double.tryParse(stdin.readLineSync() ?? '');

      if (num1 == null) {
        print('Ошибка: введите корректное число!');
        continue;
      }

      if (operation == '!') {
        continue;
      }

      print('Введите второе число:');
      double? num2 = double.tryParse(stdin.readLineSync() ?? '');

      if (num2 == null) {
        print('Ошибка: введите корректное число!');
        continue;
      }

      calculate(num1, num2, operation!);
    } catch (e) {
      print('Ошибка: ${e.toString()}');
    }
  }
}

void calculate(double a, double b, String operation) {
  switch (operation) {
    case '+':
      print('$a + $b = ${a + b}');
      break;

    case '-':
      print('$a - $b = ${a - b}');
      break;

    case '*':
      print('$a * $b = ${a * b}');
      break;

    case '/':
      if (b == 0) {
        print('Ошибка: деление на ноль!');
      } else {
        print('$a / $b = ${a / b}');
      }
      break;

    case '~/':
      if (b == 0) {
        print('Ошибка: деление на ноль!');
      } else {
        print('$a ~/ $b = ${a ~/ b}');
      }
      break;

    case '%':
      if (b == 0) {
        print('Ошибка: деление на ноль!');
      } else {
        print('$a % $b = ${a % b}');
      }
      break;

    case 'pow()':
      print('$a ^ $b = ${pow(a, b)}');
      break;

    case '==':
      print('$a == $b : ${a == b}');
      break;

    case '!=':
      print('$a != $b : ${a != b}');
      break;

    case '>':
      print('$a > $b : ${a > b}');
      break;

    case '<':
      print('$a < $b : ${a < b}');
      break;

    case '>=':
      print('$a >= $b : ${a >= b}');
      break;

    case '<=':
      print('$a <= $b : ${a <= b}');
      break;

    default:
      print('Неизвестная операция: $operation');
  }
}

void handleLogicalNot() {
  print('Введите значение (true/false):');
  String? input = stdin.readLineSync()?.toLowerCase();

  bool value;

  if (input == 'true') {
    value = true;
  } else if (input == 'false') {
    value = false;
  } else {
    print('Ошибка: введите true или false!');
    return;
  }

  print('!$value = ${!value}');
}

void handleLogicalBinary(String operation) {
  print('Введите первое значение (true/false):');
  String? input1 = stdin.readLineSync()?.toLowerCase();

  print('Введите второе значение (true/false):');
  String? input2 = stdin.readLineSync()?.toLowerCase();

  bool a, b;

  if (input1 == 'true') {
    a = true;
  } else if (input1 == 'false') {
    a = false;
  } else {
    print('Ошибка: введите true или false!');
    return;
  }

  if (input2 == 'true') {
    b = true;
  } else if (input2 == 'false') {
    b = false;
  } else {
    print('Ошибка: введите true или false!');
    return;
  }

  if (operation == '&&') {
    print('$a && $b = ${a && b}');
  } else if (operation == '||') {
    print('$a || $b = ${a || b}');
  }
}
