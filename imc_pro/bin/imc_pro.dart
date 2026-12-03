import 'package:imc_pro/services/calculadora_imc_service.dart';
import 'package:imc_pro/ui/cli_runner.dart';

void main(List<String> arguments) {
  final service = CalculadoraImcService();
  final cli = CliRunner(service);
  cli.executar();
}