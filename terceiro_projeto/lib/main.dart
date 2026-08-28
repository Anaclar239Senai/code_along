import 'package:flutter/material.dart';
import 'models/musica.dart';

void main() {
  runApp(const SpotifyApp());
}

class SpotifyApp extends StatelessWidget {
  const SpotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spotify',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const SpotifyHome(),
    );
  }
}

class SpotifyHome extends StatefulWidget {
  const SpotifyHome({super.key});

  @override
  State<SpotifyHome> createState() => _SpotifyHomeState();
}

class _SpotifyHomeState extends State<SpotifyHome> {
  int paginaSelecionada = 0;

  Musica? musicaAtual;

  final List<Musica> musicas = [
    Musica(
      id: 1,
      titulo: 'Blinding Lights',
      artista: 'The Weeknd',
      album: 'After Hours',
      imagemCapa:
          'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600',
      duracao: 200,
      genero: 'Pop',
      dataLancamento: '2020',
      numeroFaixas: 14,
      popularidade: 95,
      numeroReproducoes: 3500000000,
      explicita: false,
      disponivel: true,
      uriSpotify: 'spotify:track:blinding-lights',
      previewUrl: '',
      compositor: 'The Weeknd',
      gravadora: 'Republic Records',
    ),

    Musica(
      id: 2,
      titulo: 'Starboy',
      artista: 'The Weeknd',
      album: 'Starboy',
      imagemCapa:
          'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=600',
      duracao: 230,
      genero: 'Pop',
      dataLancamento: '2016',
      numeroFaixas: 18,
      popularidade: 94,
      numeroReproducoes: 3000000000,
      explicita: false,
      disponivel: true,
      uriSpotify: 'spotify:track:starboy',
      previewUrl: '',
      compositor: 'The Weeknd',
      gravadora: 'Republic Records',
    ),

    Musica(
      id: 3,
      titulo: 'Save Your Tears',
      artista: 'The Weeknd',
      album: 'After Hours',
      imagemCapa:
          'https://images.unsplash.com/photo-1524368535928-5b5e00ddc76b?w=600',
      duracao: 215,
      genero: 'Pop',
      dataLancamento: '2020',
      numeroFaixas: 14,
      popularidade: 93,
      numeroReproducoes: 2500000000,
      explicita: false,
      disponivel: true,
      uriSpotify: 'spotify:track:save-your-tears',
      previewUrl: '',
      compositor: 'The Weeknd',
      gravadora: 'Republic Records',
    ),

    Musica(
      id: 4,
      titulo: 'As It Was',
      artista: 'Harry Styles',
      album: 'Harrys House',
      imagemCapa:
          'https://images.unsplash.com/photo-1501386761578-eac5c94b800a?w=600',
      duracao: 167,
      genero: 'Pop',
      dataLancamento: '2022',
      numeroFaixas: 13,
      popularidade: 91,
      numeroReproducoes: 2800000000,
      explicita: false,
      disponivel: true,
      uriSpotify: 'spotify:track:as-it-was',
      previewUrl: '',
      compositor: 'Harry Styles',
      gravadora: 'Columbia Records',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: _construirPagina(),
      ),

      bottomNavigationBar: _barraInferior(),
    );
  }

  // =========================================================
  // PÁGINA PRINCIPAL
  // =========================================================

  Widget _construirPagina() {
    if (paginaSelecionada == 1) {
      return _paginaBuscar();
    }

    if (paginaSelecionada == 2) {
      return _paginaBiblioteca();
    }

    return _paginaInicio();
  }

  // =========================================================
  // INÍCIO
  // =========================================================

  Widget _paginaInicio() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [

        // Cabeçalho
        SliverToBoxAdapter(
          child: _cabecalho(),
        ),

        // Categorias
        SliverToBoxAdapter(
          child: _categorias(),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 22),
        ),

        // Playlists rápidas
        SliverToBoxAdapter(
          child: _playlistsRapidas(),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 28),
        ),

        // Tocadas recentemente
        SliverToBoxAdapter(
          child: _tituloSecao('Tocadas recentemente'),
        ),

        SliverToBoxAdapter(
          child: _listaHorizontal(),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 30),
        ),

        // Feitas para você
        SliverToBoxAdapter(
          child: _tituloSecao('Feitas para você'),
        ),

        SliverToBoxAdapter(
          child: _albunsHorizontal(),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 30),
        ),

        // Seus mixes
        SliverToBoxAdapter(
          child: _tituloSecao('Seus mixes'),
        ),

        SliverToBoxAdapter(
          child: _mixes(),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 120),
        ),
      ],
    );
  }

  // =========================================================
  // CABEÇALHO
  // =========================================================

  Widget _cabecalho() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 12),
      child: Row(
        children: [

          // Avatar
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Color(0xFF7B2CBF),
                  Color(0xFF3A0CA3),
                ],
              ),
            ),
            child: const Center(
              child: Text(
                'U',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Text(
              'Boa tarde',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              size: 27,
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.history_rounded,
              size: 27,
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.settings_outlined,
              size: 27,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CATEGORIAS
  // =========================================================

  Widget _categorias() {
    return SizedBox(
      height: 45,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        children: [

          _chip(
            'Tudo',
            selecionado: true,
          ),

          _chip('Música'),

          _chip('Podcasts'),

          _chip('Álbuns'),
        ],
      ),
    );
  }

  Widget _chip(
    String texto, {
    bool selecionado = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selecionado
              ? Colors.white
              : const Color(0xFF242424),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          texto,
          style: TextStyle(
            color: selecionado
                ? Colors.black
                : Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // PLAYLISTS RÁPIDAS
  // =========================================================

  Widget _playlistsRapidas() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 2.7,
        children: [

          _playlistCard(
            'Mix diário 1',
            musicas[0],
          ),

          _playlistCard(
            'Mix diário 2',
            musicas[1],
          ),

          _playlistCard(
            'Pop Hits',
            musicas[2],
          ),

          _playlistCard(
            'Favoritas',
            musicas[3],
          ),
        ],
      ),
    );
  }

  Widget _playlistCard(
    String titulo,
    Musica musica,
  ) {
    return GestureDetector(
      onTap: () {
        _tocarMusica(musica);
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF292929),
          borderRadius: BorderRadius.circular(5),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [

            Image.network(
              musica.imagemCapa,
              width: 55,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return _imagemFallback();
              },
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                titulo,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // TÍTULO DE SEÇÃO
  // =========================================================

  Widget _tituloSecao(String titulo) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        titulo,
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // =========================================================
  // LISTA HORIZONTAL DE MÚSICAS
  // =========================================================

  Widget _listaHorizontal() {
    return SizedBox(
      height: 205,
      child: ListView.builder(
        padding: const EdgeInsets.only(
          left: 20,
          top: 15,
          right: 10,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: musicas.length,
        itemBuilder: (context, index) {
          return _cardMusicaHorizontal(
            musicas[index],
          );
        },
      ),
    );
  }

  Widget _cardMusicaHorizontal(Musica musica) {
    return GestureDetector(
      onTap: () {
        _tocarMusica(musica);
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                musica.imagemCapa,
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return _imagemFallback(
                    width: 150,
                    height: 150,
                  );
                },
              ),
            ),

            const SizedBox(height: 9),

            Text(
              musica.titulo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 3),

            Text(
              musica.artista,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // ÁLBUNS
  // =========================================================

  Widget _albunsHorizontal() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        padding: const EdgeInsets.only(
          left: 20,
          top: 15,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: musicas.length,
        itemBuilder: (context, index) {

          final musica = musicas[index];

          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 18),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(6),
                  child: Image.network(
                    musica.imagemCapa,
                    width: 160,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  musica.album,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 3),

                Text(
                  musica.artista,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // MIXES
  // =========================================================

  Widget _mixes() {
    return SizedBox(
      height: 210,
      child: ListView(
        padding: const EdgeInsets.only(
          left: 20,
          top: 15,
        ),
        scrollDirection: Axis.horizontal,
        children: [

          _mixCard(
            'Mix de Pop',
            musicas[0],
          ),

          _mixCard(
            'Mix do Dia',
            musicas[1],
          ),

          _mixCard(
            'Descobertas',
            musicas[2],
          ),
        ],
      ),
    );
  }

  Widget _mixCard(
    String titulo,
    Musica musica,
  ) {
    return GestureDetector(
      onTap: () {
        _tocarMusica(musica);
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 18),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(6),
              child: Image.network(
                musica.imagemCapa,
                width: 160,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              titulo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // PÁGINA BUSCAR
  // =========================================================

  Widget _paginaBuscar() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 10),

          const Text(
            'Buscar',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(6),
            ),
            child: const TextField(
              style: TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                hintText: 'O que você quer ouvir?',
                hintStyle: TextStyle(
                  color: Colors.grey,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.black,
                ),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(
                  vertical: 15,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Navegue por categorias',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [

              _categoriaBuscar(
                'Pop',
                Icons.music_note,
              ),

              _categoriaBuscar(
                'Rock',
                Icons.album,
              ),

              _categoriaBuscar(
                'Hip-Hop',
                Icons.graphic_eq,
              ),

              _categoriaBuscar(
                'Eletrônica',
                Icons.headphones,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoriaBuscar(
    String titulo,
    IconData icone,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF333333),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [

          Icon(
            icone,
            size: 32,
          ),

          Text(
            titulo,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BIBLIOTECA
  // =========================================================

  Widget _paginaBiblioteca() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        const Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            15,
          ),
          child: Text(
            'Sua Biblioteca',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Row(
            children: [

              _filtroBiblioteca('Playlists'),

              _filtroBiblioteca('Artistas'),

              _filtroBiblioteca('Álbuns'),
            ],
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: ListView.builder(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            itemCount: musicas.length,
            itemBuilder: (context, index) {

              final musica = musicas[index];

              return ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(
                  vertical: 5,
                ),

                leading: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(5),
                  child: Image.network(
                    musica.imagemCapa,
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                  ),
                ),

                title: Text(
                  musica.titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Text(
                  'Música • ${musica.artista}',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                trailing: const Icon(
                  Icons.more_vert,
                ),

                onTap: () {
                  _tocarMusica(musica);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _filtroBiblioteca(String texto) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade700,
        ),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(texto),
    );
  }

  // =========================================================
  // BARRA DE MÚSICA TOCANDO
  // =========================================================

  Widget _player() {
    if (musicaAtual == null) {
      return const SizedBox();
    }

    final musica = musicaAtual!;

    return Positioned(
      left: 8,
      right: 8,
      bottom: 75,
      child: Container(
        height: 67,
        decoration: BoxDecoration(
          color: const Color(0xFF282828),
          borderRadius:
              BorderRadius.circular(5),
        ),
        child: Column(
          children: [

            Expanded(
              child: Row(
                children: [

                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(3),
                    child: Image.network(
                      musica.imagemCapa,
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          musica.titulo,
                          style: const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow:
                              TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 2),

                        Text(
                          musica.artista,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.devices_outlined,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.play_arrow_rounded,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),

            // Barra de progresso
            Container(
              height: 2,
              margin:
                  const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: LinearProgressIndicator(
                value: 0.35,
                backgroundColor:
                    Colors.grey.shade700,
                valueColor:
                    const AlwaysStoppedAnimation(
                  Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // NAVEGAÇÃO INFERIOR
  // =========================================================

  Widget _barraInferior() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.black,
      ),
      child: NavigationBar(
        backgroundColor: Colors.black,
        indicatorColor: Colors.transparent,

        selectedIndex: paginaSelecionada,

        onDestinationSelected: (index) {
          setState(() {
            paginaSelecionada = index;
          });
        },

        destinations: const [

          NavigationDestination(
            icon: Icon(
              Icons.home_outlined,
            ),
            selectedIcon: Icon(
              Icons.home,
            ),
            label: 'Início',
          ),

          NavigationDestination(
            icon: Icon(
              Icons.search,
            ),
            label: 'Buscar',
          ),

          NavigationDestination(
            icon: Icon(
              Icons.library_music_outlined,
            ),
            selectedIcon: Icon(
              Icons.library_music,
            ),
            label: 'Sua Biblioteca',
          ),
        ],
      ),
    );
  }

  // =========================================================
  // TOCAR MÚSICA
  // =========================================================

  void _tocarMusica(Musica musica) {
    setState(() {
      musicaAtual = musica;
    });
  }

  // =========================================================
  // IMAGEM FALLBACK
  // =========================================================

  Widget _imagemFallback({
    double width = 55,
    double height = 55,
  }) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFF333333),
      child: const Icon(
        Icons.music_note,
        color: Colors.white,
        size: 30,
      ),
    );
  }
}