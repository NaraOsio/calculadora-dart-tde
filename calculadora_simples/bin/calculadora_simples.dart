  import 'dart:io';

  void main() {
    print(" CALCULADORA");

    double num1 = lerNumero("Digite o primeiro número: ");
    String operacao = lerOperacao();
    double num2 = lerNumero("Digite o segundo número: ");

    processarCalculo(num1, operacao, num2);
  }
  double lerNumero(String mensagem) {
    stdout.write(mensagem);
  
    return double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;
  }

  String lerOperacao() {
    stdout.write("Digite a operação desejada: ");
    return stdin.readLineSync() ?? "";
  }

  double somar(double a, double b) => a + b;
  double subtrair(double a, double b) => a - b;
  double multiplicar(double a, double b) => a * b;
  double dividir(double a, double b) => a / b;

  void processarCalculo(double n1, String op, double n2) {
    switch (op) {
      case '+':
        print("Resultado: ${somar(n1, n2)}");
        break;
      case '-':
        print("Resultado: ${subtrair(n1, n2)}");
        break;
      case '*':
        print("Resultado: ${multiplicar(n1, n2)}");
        break;
      case '/':
        if (n2 == 0) {
          print("Erro: Não é possível dividir por zero.");
        } else {
          print("Resultado: ${dividir(n1, n2)}");
        }
        break;
      default:
        print("Erro: Operação '$op' inválida.");
        print("Dica: Use +, -, * ou /");
    }
  }