import 'dart:io';

import '../domain/entities/avaliacao_imc.dart';
import '../domain/exceptions/imc_exception.dart';
import '../services/calculadora_imc_service.dart';

/// Camada de apresentação via terminal (CLI), desacoplada da regra de negócio.
class CliRunner {
  final CalculadoraImcService _service;

  CliRunner(this._service);

  void executar() {
    stdout.writeln('==============================================');
    stdout.writeln('       CALCULADORA DE IMC PROFISSIONAL        ');
    stdout.writeln('==============================================');

    var continuar = true;

    while (continuar) {
      try {
        final double peso = _lerNumero('Informe o peso (kg) [ex: 74,5]: ');
        final double altura = _lerNumero('Informe a altura (m) [ex: 1,78]: ');

        final AvaliacaoImc resultado = _service.calcular(
          pesoKg: peso,
          alturaMetros: altura,
        );

        _exibirRelatorio(resultado);
      } on ImcException catch (e) {
        stderr.writeln('\n[ERRO DE VALIDAÇÃO] ${e.mensagem}\n');
      } on FormatException catch (e) {
        stderr.writeln('\n[ENTRADA INVÁLIDA] ${e.message}\n');
      }

      stdout.write('Deseja realizar outro cálculo? (s/n): ');
      final String? resposta = stdin.readLineSync()?.trim().toLowerCase();
      continuar = resposta == 's' || resposta == 'sim';
      stdout.writeln('');
    }

    stdout.writeln('Encerrando sistema. Até a próxima!');
  }

  double _lerNumero(String prompt) {
    stdout.write(prompt);
    final String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.trim().isEmpty) {
      throw const FormatException('O campo não pode ficar vazio.');
    }

    final String normalizado = entrada.trim().replaceAll(',', '.');
    final double? valor = double.tryParse(normalizado);

    if (valor == null) {
      throw FormatException('"$entrada" não é um número válido.');
    }

    return valor;
  }

  void _exibirRelatorio(AvaliacaoImc avaliacao) {
    final String imcFormatado =
        avaliacao.imc.toStringAsFixed(2).replaceAll('.', ',');
    final String minIdeal =
        avaliacao.pesoIdealMinimoKg.toStringAsFixed(1).replaceAll('.', ',');
    final String maxIdeal =
        avaliacao.pesoIdealMaximoKg.toStringAsFixed(1).replaceAll('.', ',');

    stdout.writeln('\n---------------- RESULTADO -------------------');
    stdout.writeln('IMC Calculado : $imcFormatado kg/m²');
    stdout.writeln('Classificação : ${avaliacao.classificacao.descricao}');
    stdout.writeln('Faixa OMS     : ${avaliacao.classificacao.faixa}');
    stdout.writeln('Peso Ideal    : entre $minIdeal kg e $maxIdeal kg');
    stdout.writeln('Orientação    : ${avaliacao.classificacao.orientacao}');
    stdout.writeln('----------------------------------------------\n');
  }
}