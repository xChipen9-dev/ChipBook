import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../componentes/portada_fallback.dart';
import '../../core/ui/app_snackbar.dart';
import '../../providers/libro_provider.dart';
import '../../servicios/libro_servicio.dart';
import 'formulario_libro_page.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final libroProvider = context.watch<LibroProvider>();
    final libroServicio = LibroServicio();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de administración'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const _AdminHero(),
            const SizedBox(height: 20),
            Expanded(
              child: libroProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : libroProvider.libros.isEmpty
                      ? const Center(
                          child: Text(
                            'No hay libros disponibles para gestionar.',
                            style: TextStyle(fontSize: 20),
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFDFC),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                                color: Colors.black.withOpacity(0.05),
                              ),
                            ],
                          ),
                          child: ListView.separated(
                            itemCount: libroProvider.libros.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 14),
                            itemBuilder: (context, index) {
                              final libro = libroProvider.libros[index];

                              return Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F5EF),
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color: const Color(0xFFE8E0D5),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: SizedBox(
                                        width: 72,
                                        height: 96,
                                        child: libro.imagenUrl.isNotEmpty
                                            ? Image.network(
                                                libro.imagenUrl,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, __, ___) {
                                                  return PortadaFallback(
                                                    titulo: libro.titulo,
                                                    compact: true,
                                                    iconSize: 16,
                                                    titleSize: 10,
                                                  );
                                                },
                                              )
                                            : PortadaFallback(
                                                titulo: libro.titulo,
                                                compact: true,
                                                iconSize: 16,
                                                titleSize: 10,
                                              ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            libro.titulo,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF23344D),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            libro.autor,
                                            style: const TextStyle(
                                              color: Color(0xFF6B7280),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: [
                                              _Tag(
                                                text: libro.categoria,
                                                dark: true,
                                              ),
                                              _Tag(
                                                text:
                                                    '${libro.precio.toStringAsFixed(2)} €',
                                              ),
                                              _Tag(
                                                text: 'Stock: ${libro.stock}',
                                              ),
                                              if (libro.destacado)
                                                const _Tag(
                                                  text: 'Destacado',
                                                  highlight: true,
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      children: [
                                        OutlinedButton.icon(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    FormularioLibroPage(
                                                  libro: libro,
                                                ),
                                              ),
                                            );
                                          },
                                          icon: const Icon(Icons.edit_outlined),
                                          label: const Text('Editar'),
                                        ),
                                        const SizedBox(height: 8),
                                        OutlinedButton.icon(
                                          onPressed: () async {
                                            await libroServicio.eliminarLibro(
                                              libro.id,
                                            );

                                            if (!context.mounted) return;

                                            AppSnackbar.success(
                                              context,
                                              'Libro eliminado correctamente',
                                            );
                                          },
                                          icon: const Icon(Icons.delete_outline),
                                          label: const Text('Eliminar'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFC9975B),
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FormularioLibroPage(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Añadir libro'),
      ),
    );
  }
}

class _AdminHero extends StatelessWidget {
  const _AdminHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AdminHeroText(),
                    SizedBox(height: 18),
                    _AdminHeroBox(),
                  ],
                )
              : const Row(
                  children: [
                    Expanded(flex: 6, child: _AdminHeroText()),
                    SizedBox(width: 24),
                    Expanded(flex: 4, child: _AdminHeroBox()),
                  ],
                );
        },
      ),
    );
  }
}

class _AdminHeroText extends StatelessWidget {
  const _AdminHeroText();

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
            'Zona de gestión',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Administra el catálogo de ChipBook',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Añade, edita o elimina libros y mantén tu tienda siempre actualizada con una gestión clara y profesional.',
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

class _AdminHeroBox extends StatelessWidget {
  const _AdminHeroBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: Colors.white.withOpacity(0.16),
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.auto_stories_rounded,
          size: 82,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final bool dark;
  final bool highlight;

  const _Tag({
    required this.text,
    this.dark = false,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = const Color(0xFFF1ECE5);
    Color fg = const Color(0xFF23344D);

    if (dark) {
      bg = const Color(0xFF23344D);
      fg = Colors.white;
    }

    if (highlight) {
      bg = const Color(0xFFC9975B);
      fg = Colors.white;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}