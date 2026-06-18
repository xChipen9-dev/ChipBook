import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/ui/app_snackbar.dart';
import '../modelos/libro.dart';
import '../providers/auth_provider.dart';
import '../providers/carrito_provider.dart';
import '../providers/favorito_provider.dart';
import '../vistas/libros/detalle_libro_page.dart';
import 'portada_fallback.dart';

class LibroCard extends StatefulWidget {
  final Book libro;

  const LibroCard({
    super.key,
    required this.libro,
  });

  @override
  State<LibroCard> createState() => _LibroCardState();
}

class _LibroCardState extends State<LibroCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final libro = widget.libro;
    final auth = context.watch<AuthProvider>();
    final favoritoProvider = context.watch<FavoritoProvider>();

    final userId = auth.user?.uid ?? '';
    final esFavorito = favoritoProvider.esFavorito(libro.id);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovered ? 1.015 : 1.0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: const Color(0xFFFFFDFC),
            boxShadow: [
              BoxShadow(
                blurRadius: _hovered ? 28 : 20,
                offset: Offset(0, _hovered ? 14 : 10),
                color: Colors.black.withOpacity(_hovered ? 0.10 : 0.06),
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetalleLibroPage(libro: libro),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: libro.imagenUrl.isNotEmpty
                              ? Image.network(
                                  libro.imagenUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) {
                                    return PortadaFallback(
                                      titulo: libro.titulo,
                                      compact: true,
                                      iconSize: 22,
                                      titleSize: 16,
                                    );
                                  },
                                )
                              : PortadaFallback(
                                  titulo: libro.titulo,
                                  compact: true,
                                  iconSize: 22,
                                  titleSize: 16,
                                ),
                        ),
                        Positioned(
                          top: 14,
                          left: 14,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _hovered
                                  ? const Color(0xFFC9975B)
                                  : const Color(0xFF23344D),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              libro.categoria,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 14,
                          right: 14,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              tooltip: 'Favorito',
                              onPressed: userId.isEmpty
                                  ? null
                                  : () async {
                                      final wasFavorite = esFavorito;

                                      await context
                                          .read<FavoritoProvider>()
                                          .toggleFavorito(
                                            userId: userId,
                                            libro: libro,
                                          );

                                      if (!context.mounted) return;

                                      AppSnackbar.info(
                                        context,
                                        wasFavorite
                                            ? '${libro.titulo} eliminado de favoritos'
                                            : '${libro.titulo} añadido a favoritos',
                                      );
                                    },
                              icon: Icon(
                                esFavorito
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: esFavorito
                                    ? Colors.red
                                    : const Color(0xFF23344D),
                              ),
                            ),
                          ),
                        ),
                        if (_hovered)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white.withOpacity(0.00),
                                      Colors.white.withOpacity(0.06),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          libro.titulo,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.2,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF23344D),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          libro.autor,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          libro.descripcion,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF6B7280),
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              '${libro.precio.toStringAsFixed(2)} €',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFC9975B),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5EFE7),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'Stock: ${libro.stock}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF23344D),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () {
                              context.read<CarritoProvider>().agregarLibro(libro);

                              AppSnackbar.success(
                                context,
                                '${libro.titulo} añadido al carrito',
                              );
                            },
                            icon: const Icon(Icons.shopping_cart_outlined),
                            label: const Text('Añadir al carrito'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}