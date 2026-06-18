import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../componentes/portada_fallback.dart';
import '../../core/ui/app_snackbar.dart';
import '../../modelos/libro.dart';
import '../../providers/auth_provider.dart';
import '../../providers/carrito_provider.dart';
import '../../providers/favorito_provider.dart';

class DetalleLibroPage extends StatelessWidget {
  final Book libro;

  const DetalleLibroPage({
    super.key,
    required this.libro,
  });

  @override
  Widget build(BuildContext context) {
    final favoritos = context.watch<FavoritoProvider>();
    final auth = context.watch<AuthProvider>();

    final esFavorito = favoritos.esFavorito(libro.id);
    final userId = auth.user?.uid ?? '';

    final width = MediaQuery.of(context).size.width;
    final compact = width < 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del libro"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: compact
                ? _DetalleVertical(
                    libro: libro,
                    esFavorito: esFavorito,
                    userId: userId,
                  )
                : _DetalleHorizontal(
                    libro: libro,
                    esFavorito: esFavorito,
                    userId: userId,
                  ),
          ),
        ),
      ),
    );
  }
}

class _DetalleHorizontal extends StatelessWidget {
  final Book libro;
  final bool esFavorito;
  final String userId;

  const _DetalleHorizontal({
    required this.libro,
    required this.esFavorito,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: _PortadaLibro(libro: libro),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 6,
          child: _InfoLibro(
            libro: libro,
            esFavorito: esFavorito,
            userId: userId,
          ),
        ),
      ],
    );
  }
}

class _DetalleVertical extends StatelessWidget {
  final Book libro;
  final bool esFavorito;
  final String userId;

  const _DetalleVertical({
    required this.libro,
    required this.esFavorito,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _PortadaLibro(libro: libro),
        const SizedBox(height: 30),
        _InfoLibro(
          libro: libro,
          esFavorito: esFavorito,
          userId: userId,
        ),
      ],
    );
  }
}

class _PortadaLibro extends StatelessWidget {
  final Book libro;

  const _PortadaLibro({required this.libro});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 420,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xFFF0EAE2),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 10),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: libro.imagenUrl.isNotEmpty
            ? Image.network(
                libro.imagenUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return PortadaFallback(
                    titulo: libro.titulo,
                    iconSize: 34,
                    titleSize: 28,
                  );
                },
              )
            : PortadaFallback(
                titulo: libro.titulo,
                iconSize: 34,
                titleSize: 28,
              ),
      ),
    );
  }
}

class _InfoLibro extends StatelessWidget {
  final Book libro;
  final bool esFavorito;
  final String userId;

  const _InfoLibro({
    required this.libro,
    required this.esFavorito,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    final favoritos = context.read<FavoritoProvider>();
    final carrito = context.read<CarritoProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          libro.titulo,
          style: const TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: Color(0xFF23344D),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          libro.autor,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF23344D),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            libro.categoria,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 26),
        Text(
          libro.descripcion,
          style: const TextStyle(
            fontSize: 16,
            height: 1.6,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 30),
        Text(
          "${libro.precio.toStringAsFixed(2)} €",
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Color(0xFFC9975B),
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () {
                carrito.agregarLibro(libro);

                AppSnackbar.success(
                  context,
                  '${libro.titulo} añadido al carrito',
                );
              },
              icon: const Icon(Icons.shopping_cart),
              label: const Text("Añadir al carrito"),
            ),
            OutlinedButton.icon(
              onPressed: userId.isEmpty
                  ? null
                  : () async {
                      final wasFavorite = esFavorito;

                      await favoritos.toggleFavorito(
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
                esFavorito ? Icons.favorite : Icons.favorite_border,
                color: esFavorito ? Colors.red : null,
              ),
              label: const Text("Favorito"),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          "Stock disponible: ${libro.stock}",
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}