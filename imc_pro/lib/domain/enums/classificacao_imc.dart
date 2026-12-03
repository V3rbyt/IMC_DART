/// Classificações oficiais de IMC segundo a Organização Mundial da Saúde (OMS).
enum ClassificacaoImc {
  magrezaGrave(
    descricao: 'Magreza grave',
    faixa: 'Menor que 16,0',
    orientacao: 'Procure acompanhamento médico e nutricional com urgência.',
  ),
  magrezaModerada(
    descricao: 'Magreza moderada',
    faixa: '16,0 a 16,9',
    orientacao: 'Atenção à ingestão calórica e avaliação nutricional.',
  ),
  magrezaLeve(
    descricao: 'Magreza leve',
    faixa: '17,0 a 18,4',
    orientacao: 'Foque em alimentação equilibrada e ganho de massa magra.',
  ),
  pesoNormal(
    descricao: 'Peso normal (Eutrofia)',
    faixa: '18,5 a 24,9',
    orientacao: 'Excelente! Mantenha hábitos saudáveis e exercícios regulares.',
  ),
  sobrepeso(
    descricao: 'Sobrepeso',
    faixa: '25,0 a 29,9',
    orientacao: 'Ajustes leves na rotina e treino já trazem ótimo resultado.',
  ),
  obesidadeGrau1(
    descricao: 'Obesidade Grau I',
    faixa: '30,0 a 34,9',
    orientacao: 'Recomendado acompanhamento com médico e nutricionista.',
  ),
  obesidadeGrau2(
    descricao: 'Obesidade Grau II (Severa)',
    faixa: '35,0 a 39,9',
    orientacao: 'Busque suporte multiprofissional para redução de riscos.',
  ),
  obesidadeGrau3(
    descricao: 'Obesidade Grau III (Mórbida)',
    faixa: '40,0 ou mais',
    orientacao: 'Acompanhamento médico especializado é indispensável.',
  );

  final String descricao;
  final String faixa;
  final String orientacao;

  const ClassificacaoImc({
    required this.descricao,
    required this.faixa,
    required this.orientacao,
  });

  /// Resolve a classificação usando pattern matching do Dart 3.
  static ClassificacaoImc fromValor(double imc) {
    return switch (imc) {
      < 16.0 => ClassificacaoImc.magrezaGrave,
      < 17.0 => ClassificacaoImc.magrezaModerada,
      < 18.5 => ClassificacaoImc.magrezaLeve,
      < 25.0 => ClassificacaoImc.pesoNormal,
      < 30.0 => ClassificacaoImc.sobrepeso,
      < 35.0 => ClassificacaoImc.obesidadeGrau1,
      < 40.0 => ClassificacaoImc.obesidadeGrau2,
      _ => ClassificacaoImc.obesidadeGrau3,
    };
  }
}