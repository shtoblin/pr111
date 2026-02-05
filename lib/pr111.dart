import 'dart:io';
import 'dart:math';

void main() {
  print('Выберите:\n 1 - Арифметика\n 2 - Сравнение\n 3 - Логика');
  var vybor = stdin.readLineSync();

  switch (vybor) {
    case '1':
      print('Введи первое число:');
      var a = double.parse(stdin.readLineSync()!);
      print('Введи второе число:');
      var b = double.parse(stdin.readLineSync()!);
      print('(+, -, *, /, ~/, %, ^)');
      var znak = stdin.readLineSync();

      switch (znak) {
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
          print('$a / $b = ${a / b}');
          break;
        case '~/':
          print('$a ~/ $b = ${a ~/ b}');
          break;
        case '%':
          print('$a % $b = ${a % b}');
          break;
        case '^':
          print('$a ^ $b = ${pow(a, b)}');
          break;
        default:
          print('Неизвестная операция');
      }
      break;

    case '2':
      print('Введи первое число:');
      var a = double.parse(stdin.readLineSync()!);
      print('Введи второе число:');
      var b = double.parse(stdin.readLineSync()!);

      print('$a == $b? ${a == b}');
      print('$a != $b? ${a != b}');
      print('$a > $b? ${a > b}');
      print('$a < $b? ${a < b}');
      print('$a >= $b? ${a >= b}');
      print('$a <= $b? ${a <= b}');
      break;

    case '3':
      print('Первое значение (true или false):');
      var a = stdin.readLineSync() == 'true';
      print('Второе значение (true или false):');
      var b = stdin.readLineSync() == 'true';

      print('$a && $b = ${a && b}');
      print('$a || $b = ${a || b}');
      print('!$a = ${!a}');
      print('!$b = ${!b}');
      break;

    default:
      print('Нет такого варианта');
  }
}