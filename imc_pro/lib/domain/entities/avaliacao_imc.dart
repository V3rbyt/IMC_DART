import '../enums/classificacao_imc.dart';

/// Entidade imutável que representa o resultado completo de uma avaliação de IMC.
final class AvaliacaoImc {
  final double pesoKg;
  final double alturaMetros;
  final double imc;
  final ClassificacaoImc classificacao;
  final double pesoIdealMinimoKg;
  final double pesoIdealMaximoKg;
  final DateTime dataCalculo;

  const AvaliacaoImc({
    required this.pesoKg,
    required this.alturaMetros,
    required this.imc,
    required this.classificacao,
    required this.pesoIdealMinimoKg,
    required this.pesoIdealMaximoKg,
    required this.dataCalculo,
  });

  /// Serializa a avaliação para Map/JSON (pronto para APIs REST ou bancos).
  Map<String, dynamic> toJson() {
    return {
      'peso_kg': double.parse(pesoKg.toStringAsFixed(2)),
      'altura_m': double.parse(alturaMetros.toStringAsFixed(2)),
      'imc': double.parse(imc.toStringAsFixed(2)),
      'classificacao': classificacao.descricao,
      'faixa': classificacao.faixa,
      'peso_ideal_min_kg': double.parse(pesoIdealMinimoKg.toStringAsFixed(1)),
      'peso_ideal_max_kg': double.parse(pesoIdealMaximoKg.toStringAsFixed(1)),
      'data_calculo': dataCalculo.toIso8601String(),
    };
  }
}