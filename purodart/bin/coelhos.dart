void main() {
  print("=== Simulador de População de Coelhos ===");

  int jovens = 1;
  int adultos = 0;

  for (int mes = 1; mes <= 12; mes++) {
    int novosAdultos = jovens;
    adultos += novosAdultos;
    jovens = adultos;
    int total = jovens + adultos;

    print(
        "Fim do Mês $mes: População de coelhos: $total, Jovens: $jovens, Adultos: $adultos");
  }

  print("\n=== Predador introduzido! ===");
  int mesAtual = 12;

  for (int i = 1; i <= 6; i++) {
    mesAtual++;
    int total = jovens + adultos;
    total = (total * 0.25).toInt();
    jovens = (total / 2).toInt();
    adultos = total - jovens;

    print(
        "Fim do Mês $mesAtual (com predador): População de coelhos: $total, Jovens: $jovens, Adultos: $adultos");
  }
}
