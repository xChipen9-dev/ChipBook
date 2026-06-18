import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../componentes/filtros_libros.dart';
import '../../componentes/libro_card.dart';
import '../../componentes/libros_skeleton_grid.dart';
import '../../providers/libro_provider.dart';

class LibroPage extends StatefulWidget {
  const LibroPage({super.key});

  @override
  State<LibroPage> createState() => _LibroPageState();
}

class _LibroPageState extends State<LibroPage> {
  static const int _pageSize = 8;
  int _visibleCount = _pageSize;

  @override
  Widget build(BuildContext context) {
    final libroProvider = context.watch<LibroProvider>();

    if (libroProvider.isLoading) {
      return const Column(
        children: [
          FiltrosLibros(),
          SizedBox(height: 18),
          LibrosSkeletonGrid(),
        ],
      );
    }

    if (libroProvider.error != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Text(
            'Error al cargar libros:\n\n${libroProvider.error}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    final libros = libroProvider.librosFiltrados;

    if (_visibleCount > libros.length && libros.isNotEmpty) {
      _visibleCount = libros.length;
    }

    final visibleLibros = libros.take(_visibleCount).toList();

    return Column(
      children: [
        const FiltrosLibros(),
        const SizedBox(height: 18),
        if (libros.isEmpty)
          const Padding(
            padding: EdgeInsets.all(30),
            child: Text(
              'No hay libros que coincidan con la búsqueda.',
              style: TextStyle(fontSize: 18),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = MediaQuery.of(context).size.width;

              int crossAxisCount = 4;
              if (screenWidth < 1280) crossAxisCount = 3;
              if (screenWidth < 920) crossAxisCount = 2;
              if (screenWidth < 640) crossAxisCount = 1;

              return Column(
                children: [
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: visibleLibros.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),
                    itemBuilder: (context, index) {
                      return LibroCard(libro: visibleLibros[index]);
                    },
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      if (_visibleCount < libros.length)
                        FilledButton.icon(
                          onPressed: () {
                            setState(() {
                              _visibleCount =
                                  (_visibleCount + _pageSize).clamp(0, libros.length);
                            });
                          },
                          icon: const Icon(Icons.expand_more),
                          label: const Text('Ver más'),
                        ),
                      if (_visibleCount > _pageSize)
                        OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _visibleCount = _pageSize.clamp(0, libros.length);
                            });
                          },
                          icon: const Icon(Icons.expand_less),
                          label: const Text('Ver menos'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Mostrando ${visibleLibros.length} de ${libros.length} libros',
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );
            },
          ),
      ],
    );
  }
}