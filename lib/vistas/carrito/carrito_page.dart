import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/carrito_provider.dart';
import '../../servicios/pedido_servicio.dart';

class CarritoPage extends StatelessWidget {
  const CarritoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final carrito = context.watch<CarritoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi carrito'),
      ),
      body: carrito.itemsList.isEmpty
          ? const _CarritoVacio()
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1300),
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
                                            _CarritoHeaderText(
                                              cantidadTexto:
                                                  'Revisa tus libros antes de completar la compra',
                                            ),
                                            SizedBox(height: 20),
                                            _CarritoHeaderIcon(),
                                          ],
                                        )
                                      : const Row(
                                          children: [
                                            Expanded(
                                              flex: 6,
                                              child: _CarritoHeaderText(
                                                cantidadTexto:
                                                    'Revisa tus libros antes de completar la compra',
                                              ),
                                            ),
                                            SizedBox(width: 24),
                                            Expanded(
                                              flex: 4,
                                              child: _CarritoHeaderIcon(),
                                            ),
                                          ],
                                        );
                                },
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Productos en tu carrito (${carrito.itemsList.length})',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF23344D),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Ajusta cantidades, elimina artículos y revisa el total antes de finalizar tu pedido.',
                              style: TextStyle(
                                fontSize: 15,
                                color: Color(0xFF6B7280),
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 22),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: carrito.itemsList.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 16),
                              itemBuilder: (context, index) {
                                final item = carrito.itemsList[index];

                                return Container(
                                  padding: const EdgeInsets.all(20),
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
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 90,
                                        height: 120,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade200,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: item.libro.imagenUrl.isNotEmpty
                                            ? Image.network(
                                                item.libro.imagenUrl,
                                                fit: BoxFit.cover,
                                                errorBuilder:
                                                    (_, __, ___) {
                                                  return const Icon(
                                                    Icons.menu_book,
                                                    size: 42,
                                                  );
                                                },
                                              )
                                            : const Icon(
                                                Icons.menu_book,
                                                size: 42,
                                              ),
                                      ),
                                      const SizedBox(width: 18),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.libro.titulo,
                                              style: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF23344D),
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              item.libro.autor,
                                              style: const TextStyle(
                                                color: Color(0xFF6B7280),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            Wrap(
                                              spacing: 10,
                                              runSpacing: 10,
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                        0xFFF5EFE7),
                                                    borderRadius:
                                                        BorderRadius
                                                            .circular(999),
                                                  ),
                                                  child: Text(
                                                    item.libro.categoria,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: Color(
                                                          0xFF23344D),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                        0xFFF5EFE7),
                                                    borderRadius:
                                                        BorderRadius
                                                            .circular(999),
                                                  ),
                                                  child: Text(
                                                    '${item.libro.precio.toStringAsFixed(2)} €',
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: Color(
                                                          0xFFC9975B),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            Wrap(
                                              spacing: 10,
                                              runSpacing: 10,
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.center,
                                              children: [
                                                _QuantityButton(
                                                  icon: Icons.remove,
                                                  onTap: () {
                                                    context
                                                        .read<
                                                            CarritoProvider>()
                                                        .disminuirCantidad(
                                                            item.libro.id);
                                                  },
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 16,
                                                    vertical: 12,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                        0xFFF8F4EE),
                                                    borderRadius:
                                                        BorderRadius
                                                            .circular(16),
                                                  ),
                                                  child: Text(
                                                    '${item.cantidad}',
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: Color(
                                                          0xFF23344D),
                                                    ),
                                                  ),
                                                ),
                                                _QuantityButton(
                                                  icon: Icons.add,
                                                  onTap: () {
                                                    context
                                                        .read<
                                                            CarritoProvider>()
                                                        .aumentarCantidad(
                                                            item.libro.id);
                                                  },
                                                ),
                                                const SizedBox(width: 8),
                                                OutlinedButton.icon(
                                                  onPressed: () {
                                                    context
                                                        .read<
                                                            CarritoProvider>()
                                                        .eliminarLibro(
                                                            item.libro.id);
                                                  },
                                                  icon: const Icon(
                                                      Icons.delete_outline),
                                                  label:
                                                      const Text('Eliminar'),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFDFC),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 14,
                        color: Colors.black.withOpacity(0.06),
                      ),
                    ],
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1300),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Total:',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF23344D),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '${carrito.totalPrecio.toStringAsFixed(2)} €',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFC9975B),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: FilledButton.icon(
                              onPressed: () async {
                                final auth =
                                    context.read<AuthProvider>();
                                final user = auth.user;
                                final userId = user?.uid;

                                if (userId == null || userId.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Debes iniciar sesión para finalizar la compra',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                final pedidoServicio = PedidoServicio();

                                final items = carrito.itemsList
                                    .map(
                                      (item) => {
                                        'libroId': item.libro.id,
                                        'titulo': item.libro.titulo,
                                        'cantidad': item.cantidad,
                                        'precio': item.libro.precio,
                                      },
                                    )
                                    .toList();

                                final userNombre =
                                    (user?.nombre ?? '').trim().isEmpty
                                        ? 'Usuario'
                                        : user!.nombre;

                                final ahora = DateTime.now();
                                final fecha =
                                    '${ahora.day.toString().padLeft(2, '0')}/${ahora.month.toString().padLeft(2, '0')}/${ahora.year} ${ahora.hour.toString().padLeft(2, '0')}:${ahora.minute.toString().padLeft(2, '0')}';

                                await pedidoServicio.guardarPedido(
                                  userId: userId,
                                  userNombre: userNombre,
                                  items: items,
                                  total: carrito.totalPrecio,
                                  fecha: fecha,
                                );

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Pedido realizado correctamente',
                                    ),
                                  ),
                                );

                                context
                                    .read<CarritoProvider>()
                                    .vaciarCarrito();
                              },
                              icon: const Icon(Icons.shopping_bag_outlined),
                              label: const Text('Finalizar compra'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _CarritoVacio extends StatelessWidget {
  const _CarritoVacio();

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
                              _EmptyCarritoHeaderText(),
                              SizedBox(height: 20),
                              _EmptyCarritoHeaderIcon(),
                            ],
                          )
                        : const Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: _EmptyCarritoHeaderText(),
                              ),
                              SizedBox(width: 24),
                              Expanded(
                                flex: 4,
                                child: _EmptyCarritoHeaderIcon(),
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
                        Icons.shopping_cart_outlined,
                        size: 52,
                        color: Color(0xFF23344D),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Tu carrito está vacío',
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
                      'Añade libros al carrito para preparar tu compra y revisar cómodamente tus próximas lecturas.',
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
                          _MiniTipCarrito(
                            icon: Icons.auto_stories_outlined,
                            text:
                                'Explora el catálogo y añade los libros que más te interesen.',
                          ),
                          SizedBox(height: 12),
                          _MiniTipCarrito(
                            icon: Icons.shopping_cart_checkout_outlined,
                            text:
                                'Revisa aquí tus productos antes de finalizar el pedido.',
                          ),
                          SizedBox(height: 12),
                          _MiniTipCarrito(
                            icon: Icons.receipt_long_outlined,
                            text:
                                'Una vez compres, tus pedidos quedarán registrados en tu historial.',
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

class _EmptyCarritoHeaderText extends StatelessWidget {
  const _EmptyCarritoHeaderText();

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
            'Tu cesta de compra',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Prepara tu próxima compra',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Desde el carrito podrás revisar tus artículos, modificar cantidades y finalizar pedidos de forma rápida y cómoda.',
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

class _EmptyCarritoHeaderIcon extends StatelessWidget {
  const _EmptyCarritoHeaderIcon();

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
          Icons.shopping_cart_outlined,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _CarritoHeaderText extends StatelessWidget {
  final String cantidadTexto;

  const _CarritoHeaderText({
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
            'Carrito activo',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Tu selección de compra',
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

class _CarritoHeaderIcon extends StatelessWidget {
  const _CarritoHeaderIcon();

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
          Icons.shopping_bag_outlined,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _MiniTipCarrito extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MiniTipCarrito({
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

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF5EFE7),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(
            icon,
            color: const Color(0xFF23344D),
          ),
        ),
      ),
    );
  }
}