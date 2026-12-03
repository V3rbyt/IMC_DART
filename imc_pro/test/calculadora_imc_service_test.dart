import 'package:imc_pro/domain/enums/classificacao_imc.dart';
import 'package:imc_pro/domain/exceptions/imc_exception.dart';
import 'package:imc_pro/services/calculadora_imc_service.dart';
import 'package:test/test.dart';

void main() {
  late CalculadoraImcService service;

  setUp(() {
    service = CalculadoraImcService();
  });

  group('CalculadoraImcService -', () {
    test('deve calcular IMC e faixa de peso ideal corretamente', () {
      final resultado = service.calcular(pesoKg: 70.0, alturaMetros: 1.75);

      expect(resultado.imc, closeTo(22.86, 0.01));
      expect(resultado.classificacao, equals(ClassificacaoImc.pesoNormal));
      expect(resultado.pesoIdealMinimoKg, closeTo(56.7, 0.1));
      expect(resultado.pesoIdealMaximoKg, closeTo(76.3, 0.1));
    });

    test('deve classificar corretamente diferentes faixas da OMS', () {
      expect(
        service.calcular(pesoKg: 45, alturaMetros: 1.75).classificacao,
        ClassificacaoImc.magrezaGrave,
      );
      expect(
        service.calcular(pesoKg: 85, alturaMetros: 1.75).classificacao,
        ClassificacaoImc.sobrepeso,
      );
      expect(
        service.calcular(pesoKg: 100, alturaMetros: 1.75).classificacao,
        ClassificacaoImc.obesidadeGrau1,
      );
      expect(
        service.calcular(pesoKg: 130, alturaMetros: 1.75).classificacao,
        ClassificacaoImc.obesidadeGrau3,
      );
    });

    test('deve lançar DadosInvalidosException para peso inválido', () {
      expect(
        () => service.calcular(pesoKg: 0, alturaMetros: 1.75),
        throwsA(isA<DadosInvalidosException>()),
      );
      expect(
        () => service.calcular(pesoKg: -10, alturaMetros: 1.75),
        throwsA(isA<DadosInvalidosException>()),
      );
    });

    test('deve lançar DadosInvalidosException para altura irreal', () {
      expect(
        () => service.calcular(pesoKg: 70, alturaMetros: 0.10),
        throwsA(isA<DadosInvalidosException>()),
      );
      expect(
        () => service.calcular(pesoKg: 70, alturaMetros: 3.50),
        throwsA(isA<DadosInvalidosException>()),
      );
    });
  });
}