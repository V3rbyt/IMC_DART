/// Exceção base para erros de domínio no cálculo de IMC.
sealed class ImcException implements Exception {
  final String mensagem;

  const ImcException(this.mensagem);

  @override
  String toString() => 'ImcException: $mensagem';
}

/// Lançada quando peso ou altura estão fora dos limites fisiológicos válidos.
final class DadosInvalidosException extends ImcException {
  const DadosInvalidosException(super.mensagem);
}