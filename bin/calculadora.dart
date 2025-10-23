import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  String? operacao = "";
  List<String> operacoes = <String>["+", "-", "*", "/"];

  void soma() {
    print(numeroUm + numeroDois);
  }

  void subtracao() {
    print(numeroUm - numeroDois);
  }

  void multiplicacao() {
    print(numeroUm * numeroDois);
  }

  void divisao() {
    print(numeroUm / numeroDois);
  }

  void calcular() {
    switch (operacao) {
      case "+":
        soma();
     
      case "-":
        subtracao();
    
      case "*":
        multiplicacao();
      
      case "/":
        divisao();
      
      break;
    }
  }

  void getOperacao() {
    print("Digite uma operação: ");
    print("[+] Soma");
    print("[-] Subtração");
    print("[*] Multiplicação");
    print("[/] Divisão");
    String? entrada = stdin.readLineSync();

    if (entrada != null) {
      if (operacoes.contains(entrada)) {
        operacao = entrada;
      }
      else {
        print("Operação Inválida");
        getOperacao();
      }
    }
  }

  print("Digite o primeiro valor: ");
  String? entrada = stdin.readLineSync();

  // validação do primeiro número
if (entrada != null && double.tryParse(entrada) != null) {
  numeroUm = double.parse(entrada);
} else {
  print("Entrada inválida! Digite um número.");
  exit(0);
}

getOperacao();

print("Digite o segundo valor: ");
String? entrada2 = stdin.readLineSync();

// validação do segundo número
if (entrada2 != null && double.tryParse(entrada2) != null) {
  numeroDois = double.parse(entrada2);
} else {
  print("Entrada inválida! Digite um número.");
  exit(0);
}

  print("O resultado da operação é: ");
  calcular();
}
