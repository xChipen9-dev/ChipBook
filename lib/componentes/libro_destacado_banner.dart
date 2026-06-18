import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/ui/app_snackbar.dart';
import '../modelos/libro.dart';
import '../providers/carrito_provider.dart';
import '../providers/libro_provider.dart';
import '../vistas/libros/detalle_libro_page.dart';
import 'portada_fallback.dart';

class LibroDestacadoBanner extends StatelessWidget {
  const LibroDestacadoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibroProvider>();

    if (provider.isLoading || provider.librosDestacados.isEmpty) {
      return const SizedBox.shrink();
    }

    final Book libro = provider.librosDestacados.first;
    final compact = MediaQuery.of(context).size.width < 950;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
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
      child: compact
          ? _CompactBanner(libro: libro)
          : _WideBanner(libro: libro),
    );
  }
}

class _WideBanner extends StatelessWidget {
  final Book libro;

  const _WideBanner({required this.libro});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: _BannerCover(libro: libro),
        ),
        const SizedBox(width: 26),
        Expanded(
          flex: 6,
          child: _BannerInfo(libro: libro),
        ),
      ],
    );
  }
}

class _CompactBanner extends StatelessWidget {
  final Book libro;

  const _CompactBanner({required this.libro});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BannerCover(libro: libro),
        const SizedBox(height: 22),
        _BannerInfo(libro: libro),
      ],
    );
  }
}

class _BannerCover extends StatelessWidget {
  final Book libro;

  const _BannerCover({required this.libro});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: 320,
        child: libro.imagenUrl.isNotEmpty
            ? Image.network(
                libro.imagenUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return PortadaFallback(
                    titulo: libro.titulo,
                    iconSize: 30,
                    titleSize: 24,
                  );
                },
              )
            : PortadaFallback(
                titulo: libro.titulo,
                iconSize: 30,
                titleSize: 24,
              ),
      ),
    );
  }
}

class _BannerInfo extends StatelessWidget {
  final Book libro;

  const _BannerInfo({required this.libro});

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
            'Recomendación principal',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          libro.titulo,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          libro.autor,
          style: TextStyle(
            color: Colors.white.withOpacity(0.86),
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          libro.descripcion,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white.withOpacity(0.86),
            fontSize: 15,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC9975B),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                context.read<CarritoProvider>().agregarLibro(libro);
                AppSnackbar.success(
                  context,
                  '${libro.titulo} añadido al carrito',
                );
              },
              icon: const Icon(Icons.shopping_cart_outlined),
              label: const Text('Comprar ahora'),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withOpacity(0.28),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalleLibroPage(libro: libro),
                  ),
                );
              },
              icon: const Icon(Icons.open_in_new),
              label: const Text('Ver detalle'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _Badge(text: libro.categoria),
            _Badge(text: '${libro.precio.toStringAsFixed(2)} €'),
            _Badge(text: 'Stock: ${libro.stock}'),
          ],
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;

  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}