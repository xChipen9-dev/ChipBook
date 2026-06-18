import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/ui/categoria_utils.dart';
import '../modelos/libro.dart';
import '../providers/libro_provider.dart';
import 'libro_card.dart';

class CategoriasCarouselsSection extends StatelessWidget {
  final Map<String, GlobalKey> sectionKeys;

  const CategoriasCarouselsSection({
    super.key,
    required this.sectionKeys,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibroProvider>();

    if (provider.isLoading || provider.libros.isEmpty) {
      return const SizedBox.shrink();
    }

    final categorias = categoriasUnicasNormalizadas(
      provider.libros.map((libro) => libro.categoria),
    ).where((c) => c != 'Todas').toList();

    return Column(
      children: categorias.map((categoria) {
        final librosCategoria = provider.libros
            .where(
              (libro) => normalizarCategoria(libro.categoria) == categoria,
            )
            .take(10)
            .toList();

        if (librosCategoria.isEmpty) {
          return const SizedBox.shrink();
        }

        final sectionKey = sectionKeys.putIfAbsent(
          categoria,
          () => GlobalKey(),
        );

        return _CategoriaCarouselBlock(
          key: sectionKey,
          categoria: categoria,
          libros: librosCategoria,
        );
      }).toList(),
    );
  }
}

class _CategoriaCarouselBlock extends StatefulWidget {
  final String categoria;
  final List<Book> libros;

  const _CategoriaCarouselBlock({
    super.key,
    required this.categoria,
    required this.libros,
  });

  @override
  State<_CategoriaCarouselBlock> createState() => _CategoriaCarouselBlockState();
}

class _CategoriaCarouselBlockState extends State<_CategoriaCarouselBlock> {
  final ScrollController _scrollController = ScrollController();

  bool _canGoLeft = false;
  bool _canGoRight = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateArrows);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateArrows();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateArrows);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateArrows() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;
    final canLeft = position.pixels > 0;
    final canRight = position.pixels < position.maxScrollExtent;

    if (canLeft != _canGoLeft || canRight != _canGoRight) {
      setState(() {
        _canGoLeft = canLeft;
        _canGoRight = canRight;
      });
    }
  }

  Future<void> _scrollBy(double offset) async {
    if (!_scrollController.hasClients) return;

    final target = (_scrollController.offset + offset).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );

    await _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _handlePointerSignal(PointerSignalEvent pointerSignal) {
    if (!_scrollController.hasClients) return;

    if (pointerSignal is PointerScrollEvent) {
      final nextOffset =
          (_scrollController.offset + pointerSignal.scrollDelta.dy).clamp(
        0.0,
        _scrollController.position.maxScrollExtent,
      );

      _scrollController.jumpTo(nextOffset);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.categoria,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF23344D),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Explora una selección destacada de la categoría ${widget.categoria}.',
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF6B7280),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _ArrowButton(
                icon: Icons.chevron_left,
                enabled: _canGoLeft,
                onTap: () => _scrollBy(-900),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 430,
                  child: Listener(
                    onPointerSignal: _handlePointerSignal,
                    child: ListView.separated(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.libros.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 18),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 280,
                          child: LibroCard(libro: widget.libros[index]),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _ArrowButton(
                icon: Icons.chevron_right,
                enabled: _canGoRight,
                onTap: () => _scrollBy(900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: enabled ? const Color(0xFF23344D) : const Color(0xFFE8E0D5),
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: enabled ? onTap : null,
          child: SizedBox(
            width: 52,
            height: 52,
            child: Icon(
              icon,
              color: enabled ? Colors.white : const Color(0xFF7B8794),
            ),
          ),
        ),
      ),
    );
  }
}