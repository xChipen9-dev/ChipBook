import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/ui/app_snackbar.dart';
import '../modelos/libro.dart';
import '../providers/carrito_provider.dart';
import '../providers/libro_provider.dart';
import '../vistas/libros/detalle_libro_page.dart';
import 'portada_fallback.dart';

class LibrosDestacadosSlider extends StatefulWidget {
  const LibrosDestacadosSlider({super.key});

  @override
  State<LibrosDestacadosSlider> createState() => _LibrosDestacadosSliderState();
}

class _LibrosDestacadosSliderState extends State<LibrosDestacadosSlider> {
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;
  int _lastItemCount = 0;

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoSlide(int itemCount) {
    if (_lastItemCount == itemCount && _timer != null) return;

    _lastItemCount = itemCount;
    _timer?.cancel();

    if (itemCount <= 1) return;

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_pageController.hasClients) return;

      final nextPage = (_currentPage + 1) % itemCount;

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibroProvider>();
    final destacados = provider.librosDestacados;

    if (provider.isLoading || destacados.isEmpty) {
      return const SizedBox.shrink();
    }

    _startAutoSlide(destacados.length);

    final compact = MediaQuery.of(context).size.width < 950;
    final sliderHeight = compact ? 620.0 : 410.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          SizedBox(
            height: sliderHeight,
            child: PageView.builder(
              controller: _pageController,
              itemCount: destacados.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return _DestacadoSlide(libro: destacados[index]);
              },
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              destacados.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 28 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? const Color(0xFF23344D)
                      : const Color(0xFFD9D2C8),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DestacadoSlide extends StatelessWidget {
  final Book libro;

  const _DestacadoSlide({required this.libro});

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.of(context).size.width < 950;

    return Container(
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
          ? Column(
              children: [
                Expanded(child: _Cover(libro: libro)),
                const SizedBox(height: 20),
                _Info(libro: libro),
              ],
            )
          : Row(
              children: [
                Expanded(
                  flex: 4,
                  child: _Cover(libro: libro),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 6,
                  child: Center(
                    child: _Info(libro: libro),
                  ),
                ),
              ],
            ),
    );
  }
}

class _Cover extends StatelessWidget {
  final Book libro;

  const _Cover({required this.libro});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: 320,
        width: double.infinity,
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

class _Info extends StatelessWidget {
  final Book libro;

  const _Info({required this.libro});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Destacado de la semana',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          libro.titulo,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          libro.autor,
          style: TextStyle(
            color: Colors.white.withOpacity(0.86),
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          libro.descripcion,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white.withOpacity(0.86),
            fontSize: 15,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 18),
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
        const SizedBox(height: 16),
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