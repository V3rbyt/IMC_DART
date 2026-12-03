import '../domain/entities/avaliacao_imc.dart';
import '../domain/enums/classificacao_imc.dart';
import '../domain/exceptions/imc_exception.dart';

/// Serviço responsável pelas regras de negócio e validação do cálculo de IMC.
class CalculadoraImcService {
  static const double _pesoMinimoKg = 2.0;
  static const double _pesoMaximoKg = 600.0;
  static const double _alturaMinimaMetros = 0.40;
  static const double _alturaMaximaMetros = 2.80;

  static const double _imcIdealMinimo = 18.5;
  static const double _imcIdealMaximo = 24.9;

  /// Executa o cálculo do IMC, valida os dados e retorna a [AvaliacaoImc].
  ///
  /// Lança [DadosInvalidosException] se peso ou altura forem irreais/inválidos.
  AvaliacaoImc calcular({
    required double pesoKg,
    required double alturaMetros,
  }) {
    _validarEntrada(pesoKg: pesoKg, alturaMetros: alturaMetros);

    final double alturaAoQuadrado = alturaMetros * alturaMetros;
    final double imcBruto = pesoKg / alturaAoQuadrado;

    final double pesoMinimoSaudavel = _imcIdealMinimo * alturaAoQuadrado;
    final double pesoMaximoSaudavel = _imcIdealMaximo * alturaAoQuadrado;

    return AvaliacaoImc(
      pesoKg: pesoKg,
      alturaMetros: alturaMetros,
      imc: imcBruto,
      classificacao: ClassificacaoImc.fromValor(imcBruto),
      pesoIdealMinimoKg: pesoMinimoSaudavel,
      pesoIdealMaximoKg: pesoMaximoSaudavel,
      dataCalculo: DateTime.now(),
    );
  }

  void _validarEntrada({
    required double pesoKg,
    required double alturaMetros,
  }) {
    if (pesoKg.isNaN ||
        pesoKg.isInfinite ||
        pesoKg < _pesoMinimoKg ||
        pesoKg > _pesoMaximoKg) {
      throw const DadosInvalidosException(
        'Peso inválido. Informe um valor entre 2 kg e 600 kg.',
      );
    }

    if (alturaMetros.isNaN ||
        alturaMetros.isInfinite ||
        alturaMetros < _alturaMinimaMetros ||
        alturaMetros > _alturaMaximaMetros) {
      throw const DadosInvalidosException(
        'Altura inválida. Informe um valor em metros entre 0,40 m e 2,80 m.',
      );
    }
  }
}