class Musica {
  // Atributos obrigatórios
  final int id;
  final String titulo;
  final String artista;
  final String album;
  final String imagemCapa;
  final int duracao;

  // Atributos opcionais
  final String genero;
  final String dataLancamento;
  final int numeroFaixas;
  final int popularidade;
  final int numeroReproducoes;
  final bool explicita;
  final bool disponivel;
  final String uriSpotify;
  final String previewUrl;
  final String compositor;
  final String gravadora;

  Musica({
    required this.id,
    required this.titulo,
    required this.artista,
    required this.album,
    required this.imagemCapa,
    required this.duracao,
    this.genero = '',
    this.dataLancamento = '',
    this.numeroFaixas = 1,
    this.popularidade = 0,
    this.numeroReproducoes = 0,
    this.explicita = false,
    this.disponivel = true,
    this.uriSpotify = '',
    this.previewUrl = '',
    this.compositor = '',
    this.gravadora = '',
  });
}