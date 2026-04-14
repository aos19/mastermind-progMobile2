/******************************************************************************
Welcome to GDB Online.
GDB online is an online compiler and debugger tool for C, C++, Python, Java, PHP, Ruby, Perl,
C#, OCaml, VB, Swift, Pascal, Fortran, Haskell, Objective-C, Assembly, HTML, CSS, JS, SQLite, Prolog.
Code, Compile, Run and Debug online from anywhere in world.

*******************************************************************************/
import 'dart:math';
import 'dart:core';
import 'dart:io';

void main() {
  print("======== SEJA BEM-VINDO AO MASTERMIND ========");
  print("REGRAS: \n- Você deve advinhar uma sequencia de 4 dígitos; \n- Você possui 10 tentativas;");
  print("- A cada tentativa sua serão mostrados: \n\t *Pinos Pretos: quantos números dos estão certos e nas posições certas");
  print("\t *Pinos brancos: quantos números que estão certos mas nas posições erradas \n- Boa Sorte!");
  
    Random random = Random();
    int vidas = 10;

  // 4 dígitos entre 1 e 6
  List<int> senhaSecreta = List.generate(4, (_) => random.nextInt(6) + 1);

  bool ganhou = false;

  while (vidas > 0 && !ganhou) {
    print("\nTentativas restantes: $vidas");
    print("Digite um palpite de 4 números (1-6) separados por espaço:");
    
    // Interface de Usuário
    String? input = stdin.readLineSync();

    // Validação da entrada
    if (input == null || input.trim().isEmpty) {
      print("Entrada inválida.");
      continue;
    }

    List<String> partes = input.trim().split(' ');
    if (partes.length != 4) {
      print("Erro: Digite exatamente 4 números.");
      continue;
    }

    List<int> palpite = [];
    bool entradaValida = true;
    for (var p in partes) {
      int? num = int.tryParse(p);
      if (num == null || num < 1 || num > 6) {
        print("Erro: Os números devem ser entre 1 e 6.");
        entradaValida = false;
        break;
      }
      palpite.add(num);
    }

    if (!entradaValida) continue;

    // Sistema de Feedback
    int pinosPretos = 0;
    int pinosBrancos = 0;
    
    // Listas auxiliares para não contar o mesmo pino duas vezes
    List<bool> senhaUsada = List.filled(4, false);
    List<bool> palpiteUsado = List.filled(4, false);

    // Pinos Pretos
    for (int i = 0; i < 4; i++) {
      if (palpite[i] == senhaSecreta[i]) {
        pinosPretos++;
        senhaUsada[i] = true;
        palpiteUsado[i] = true;
      }
    }

    // Pinos Brancos
    for (int i = 0; i < 4; i++) {
      if (!palpiteUsado[i]) {
        for (int j = 0; j < 4; j++) {
          if (!senhaUsada[j] && palpite[i] == senhaSecreta[j]) {
            pinosBrancos++;
            senhaUsada[j] = true;
            break;
          }
        }
      }
    }

    print("Feedback: $pinosPretos Pinos Pretos (Corretos), $pinosBrancos Pinos Brancos (Posição errada)");

    // 4. Condições de Parada
    if (pinosPretos == 4) {
      ganhou = true;
      print("\n========================");
      print("PARABÉNS! Você venceu!");
      print("========================");
    } else {
      vidas--;
    }
  }

  if (!ganhou) {
    print("\n========================");
    print("GAME OVER! A senha era: $senhaSecreta");
    print("========================");
  }
}
