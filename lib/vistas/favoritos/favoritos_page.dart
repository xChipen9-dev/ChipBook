import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../componentes/libro_card.dart';
import '../../providers/favorito_provider.dart';
import '../../providers/libro_provider.dart';

class FavoritosPage extends StatelessWidget {
  const FavoritosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritosProvider = context.watch<FavoritoProvider>();
    final libroProvider = context.watch<LibroProvider>();

    final favoritosIds = favoritosProvider.favoritosIds;
    final favoritos = libroProvider.libros
        .where((libro) => favoritosIds.contains(libro.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis favoritos'),
      ),
      body: libroProvider.isLoading || favoritosProvider.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : favoritos.isEmpty
              ? const _FavoritosVacios()
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1400),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(28),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF23344D),
                                  Color(0xFF506680),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 24,
                                  offset: const Offset(0, 12),
                                  color: Colors.black.withOpacity(0.10),
                                ),
                              ],
                            ),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final compact = constraints.maxWidth < 900;

                                return compact
                                    ? const Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _FavoritosHeaderText(
                                            cantidadTexto:
                                                'Tu selección guardada en ChipBook',
                                          ),
                                          SizedBox(height: 20),
                                          _FavoritosHeaderIcon(),
                                        ],
                                      )
                                    : const Row(
                                        children: [
                                          Expanded(
                                            flex: 6,
                                            child: _FavoritosHeaderText(
                                              cantidadTexto:
                                                  'Tu selección guardada en ChipBook',
                                            ),
                                          ),
                                          SizedBox(width: 24),
                                          Expanded(
                                            flex: 4,
                                            child: _FavoritosHeaderIcon(),
                                          ),
                                        ],
                                      );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Libros guardados (${favoritos.length})',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF23344D),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Accede rápidamente a tus lecturas favoritas y añádelas al carrito cuando quieras.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Color(0xFF6B7280),
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 22),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              int crossAxisCount = 4;

                              if (constraints.maxWidth < 1280) {
                                crossAxisCount = 3;
                              }
                              if (constraints.maxWidth < 920) {
                                crossAxisCount = 2;
                              }
                              if (constraints.maxWidth < 640) {
                                crossAxisCount = 1;
                              }

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: favoritos.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  crossAxisSpacing: 20,
                                  mainAxisSpacing: 20,
                                  childAspectRatio: 0.62,
                                ),
                                itemBuilder: (context, index) {
                                  return LibroCard(libro: favoritos[index]);
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
    );
  }
}

class _FavoritosVacios extends StatelessWidget {
  const _FavoritosVacios();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF23344D),
                      Color(0xFF506680),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                      color: Colors.black.withOpacity(0.10),
                    ),
                  ],
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 900;

                    return compact
                        ? const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _EmptyHeaderText(),
                              SizedBox(height: 20),
                              _EmptyHeaderIcon(),
                            ],
                          )
                        : const Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: _EmptyHeaderText(),
                              ),
                              SizedBox(width: 24),
                              Expanded(
                                flex: 4,
                                child: _EmptyHeaderIcon(),
                              ),
                            ],
                          );
                  },
                ),
              ),
              const SizedBox(height: 26),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDFC),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                      color: Colors.black.withOpacity(0.05),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5EFE7),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                            color: Colors.black.withOpacity(0.05),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        size: 52,
                        color: Color(0xFF23344D),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Todavía no has añadido libros a favoritos',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF23344D),
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Guarda aquí los libros que más te interesen para tenerlos siempre a mano y volver a ellos cuando quieras.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.menu_book_outlined),
                          label: const Text('Explorar catálogo'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Volver a la tienda'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F4EE),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Column(
                        children: [
                          _MiniTip(
                            icon: Icons.favorite_border,
                            text:
                                'Pulsa el corazón en cualquier libro para guardarlo.',
                          ),
                          SizedBox(height: 12),
                          _MiniTip(
                            icon: Icons.shopping_cart_outlined,
                            text:
                                'Después podrás añadir tus favoritos al carrito más rápido.',
                          ),
                          SizedBox(height: 12),
                          _MiniTip(
                            icon: Icons.auto_stories_outlined,
                            text:
                                'Crea tu propia selección de lecturas pendientes.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyHeaderText extends StatelessWidget {
  const _EmptyHeaderText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Tu espacio personal',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Construye tu biblioteca favorita',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Tus favoritos te permitirán guardar lecturas interesantes, volver a ellas más tarde y preparar tus próximas compras con una experiencia más cómoda y organizada.',
          style: TextStyle(
            color: Colors.white.withOpacity(0.88),
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _EmptyHeaderIcon extends StatelessWidget {
  const _EmptyHeaderIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: Colors.white.withOpacity(0.16),
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.favorite_border_rounded,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _FavoritosHeaderText extends StatelessWidget {
  final String cantidadTexto;

  const _FavoritosHeaderText({
    required this.cantidadTexto,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Favoritos guardados',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Tus libros favoritos',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          cantidadTexto,
          style: TextStyle(
            color: Colors.white.withOpacity(0.88),
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _FavoritosHeaderIcon extends StatelessWidget {
  const _FavoritosHeaderIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: Colors.white.withOpacity(0.16),
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.favorite_rounded,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _MiniTip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MiniTip({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFC9975B)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF374151),
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}