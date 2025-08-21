import 'dart:io';

void main() {
  final exp = RegExp(r'^\s*(-?\d+(?:\.\d+)?)\s*([+\-*/])\s*(-?\d+(?:\.\d+)?)\s*$');

  while (true) {
    stdout.write('Faça sua conta ou digite "sair": ');
    var entrada = stdin.readLineSync();
    if (entrada == null || entrada.toLowerCase() == 'sair') break;

    var m = exp.firstMatch(entrada);
    if (m == null) { print('Conta inválida.'); continue; }

    var a = double.parse(m.group(1)!);
    var op = m.group(2)!;
    var b = double.parse(m.group(3)!);

    double? r;
    switch (op) {
      case '+': r = a + b; break;
      case '-': r = a - b; break;
      case '*': r = a * b; break;
      case '/': if (b == 0) { print('Divisão por zero.'); continue; } r = a / b; break;
    }

    print('Resultado: $r');
  }
}
