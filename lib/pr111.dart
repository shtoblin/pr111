import 'dart:io';
import 'dart:math';

void main() {
  print('Выберите операцию:');
  print('1 - Арифметические');
  print('2 - Сравнение');
  print('3 - Логические');
  stdout.write(': ');
  var choice = stdin.readLineSync();
  
  if (choice == '1') {
    arif();
  } else if (choice == '2') {
    srav();
  } else if (choice == '3') {
    logi();
  } else {
    print('Неверный выбор');
  }
}

void arif() {
  stdout.write('Введите первое число: ');
  var a = double.parse(stdin.readLineSync()!);
  stdout.write('Введите второе число: ');
  var b = double.parse(stdin.readLineSync()!);
  stdout.write('Выберите операцию (+, -, *, /, ~/, %, ^): ');
  var op = stdin.readLineSync();
  
  if (op == '+') {
    print('$a + $b = ${a + b}');
  } else if (op == '-') {
    print('$a - $b = ${a - b}');
  } else if (op == '*') {
    print('$a * $b = ${a * b}');
  } else if (op == '/') {
    if (b != 0) {
      print('$a / $b = ${a / b}');
    } else {
      print('Ошибка: деление на ноль');
    }
  } else if (op == '~/') {
    if (b != 0) {
      print('$a ~/ $b = ${a ~/ b}');
    } else {
      print('Ошибка: деление на ноль');
    }
  } else if (op == '%') {
    if (b != 0) {
      print('$a % $b = ${a % b}');
    } else {
      print('Ошибка: деление на ноль');
    }
  } else if (op == '^') {
    print('$a ^ $b = ${pow(a, b)}');
  } else {
    print('Неизвестная операция');
  }
}

void srav() {
  stdout.write('Введите первое число: ');
  var a = double.parse(stdin.readLineSync()!);
  stdout.write('Введите второе число: ');
  var b = double.parse(stdin.readLineSync()!);
  
  print('$a == $b: ${a == b}');
  print('$a != $b: ${a != b}');
  print('$a > $b: ${a > b}');
  print('$a < $b: ${a < b}');
  print('$a >= $b: ${a >= b}');
  print('$a <= $b: ${a <= b}');
}

void logi() {
  bool log(String prompt) {
    while (true) {
      stdout.write(prompt);
      var input = stdin.readLineSync()!.toLowerCase();
      if (input == 'true') return true;
      if (input == 'false') return false;
      print('Введите true или false');
    }
  }
  
  var a = log('Введите первое значение (true/false): ');
  var b = log('Введите второе значение (true/false): ');
  
  print('$a && $b = ${a && b}');
  print('$a || $b = ${a || b}');
  print('!$a = ${!a}');
  print('!$b = ${!b}');
}