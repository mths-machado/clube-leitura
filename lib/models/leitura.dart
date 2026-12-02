/// Representa uma leitura registrada no clube de leitura.
class Leitura {
  /// Cria uma instância de [Leitura].
  const Leitura({
    required this.livro,
    required this.leitor,
    required this.genero,
  });

  final String livro;
  final String leitor;
  final String genero;
}
