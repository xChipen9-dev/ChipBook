import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/pedido_provider.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final auth = context.read<AuthProvider>();
      final pedidoProvider = context.read<PedidoProvider>();

      final userId = auth.user?.uid;
      if (userId != null && userId.isNotEmpty) {
        pedidoProvider.escucharPedidos(userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pedidoProvider = context.watch<PedidoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis pedidos'),
      ),
      body: pedidoProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : pedidoProvider.error != null
              ? Center(
                  child: Text(
                    'Error al cargar pedidos:\n${pedidoProvider.error}',
                    textAlign: TextAlign.center,
                  ),
                )
              : pedidoProvider.pedidos.isEmpty
                  ? const _PedidosVacios()
                  : SingleChildScrollView(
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
                                    final compact =
                                        constraints.maxWidth < 900;

                                    return compact
                                        ? const Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _PedidosHeaderText(
                                                cantidadTexto:
                                                    'Consulta aquí tus compras realizadas en ChipBook',
                                              ),
                                              SizedBox(height: 20),
                                              _PedidosHeaderIcon(),
                                            ],
                                          )
                                        : const Row(
                                            children: [
                                              Expanded(
                                                flex: 6,
                                                child: _PedidosHeaderText(
                                                  cantidadTexto:
                                                      'Consulta aquí tus compras realizadas en ChipBook',
                                                ),
                                              ),
                                              SizedBox(width: 24),
                                              Expanded(
                                                flex: 4,
                                                child: _PedidosHeaderIcon(),
                                              ),
                                            ],
                                          );
                                  },
                                ),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Pedidos realizados (${pedidoProvider.pedidos.length})',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF23344D),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Revisa el historial de compras, consulta el contenido de cada pedido y controla fácilmente tus adquisiciones.',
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
                                itemCount: pedidoProvider.pedidos.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 18),
                                itemBuilder: (context, index) {
                                  final pedido =
                                      pedidoProvider.pedidos[index];

                                  return Container(
                                    padding: const EdgeInsets.all(22),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFFDFC),
                                      borderRadius:
                                          BorderRadius.circular(28),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 20,
                                          offset: const Offset(0, 10),
                                          color:
                                              Colors.black.withOpacity(0.05),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        LayoutBuilder(
                                          builder: (context, constraints) {
                                            final compact =
                                                constraints.maxWidth < 760;

                                            final left = Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Pedido #${pedido.id.substring(0, 6)}',
                                                  style: const TextStyle(
                                                    fontSize: 24,
                                                    fontWeight:
                                                        FontWeight.w800,
                                                    color:
                                                        Color(0xFF23344D),
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  'Fecha: ${pedido.fecha}',
                                                  style: const TextStyle(
                                                    color: Color(0xFF6B7280),
                                                    fontWeight:
                                                        FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            );

                                            final right = Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 12,
                                              ),
                                              decoration: BoxDecoration(
                                                color:
                                                    const Color(0xFFF5EFE7),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        999),
                                              ),
                                              child: Text(
                                                'Total: ${pedido.total.toStringAsFixed(2)} €',
                                                style: const TextStyle(
                                                  color: Color(0xFFC9975B),
                                                  fontSize: 20,
                                                  fontWeight:
                                                      FontWeight.w800,
                                                ),
                                              ),
                                            );

                                            if (compact) {
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  left,
                                                  const SizedBox(height: 14),
                                                  right,
                                                ],
                                              );
                                            }

                                            return Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(child: left),
                                                const SizedBox(width: 20),
                                                right,
                                              ],
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 18),
                                        Container(
                                          width: double.infinity,
                                          padding:
                                              const EdgeInsets.all(18),
                                          decoration: BoxDecoration(
                                            color:
                                                const Color(0xFFF8F4EE),
                                            borderRadius:
                                                BorderRadius.circular(22),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Contenido del pedido',
                                                style: TextStyle(
                                                  fontWeight:
                                                      FontWeight.w800,
                                                  color:
                                                      Color(0xFF23344D),
                                                  fontSize: 16,
                                                ),
                                              ),
                                              const SizedBox(height: 14),
                                              ...pedido.items.map(
                                                (item) => Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 10),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          item['titulo'],
                                                          style:
                                                              const TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600,
                                                            color: Color(
                                                                0xFF374151),
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 12,
                                                          vertical: 8,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      999),
                                                        ),
                                                        child: Text(
                                                          'x${item['cantidad']}',
                                                          style:
                                                              const TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700,
                                                            color: Color(
                                                                0xFF23344D),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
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

class _PedidosVacios extends StatelessWidget {
  const _PedidosVacios();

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
                              _EmptyPedidosHeaderText(),
                              SizedBox(height: 20),
                              _EmptyPedidosHeaderIcon(),
                            ],
                          )
                        : const Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: _EmptyPedidosHeaderText(),
                              ),
                              SizedBox(width: 24),
                              Expanded(
                                flex: 4,
                                child: _EmptyPedidosHeaderIcon(),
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
                        Icons.receipt_long_outlined,
                        size: 52,
                        color: Color(0xFF23344D),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Todavía no has realizado ningún pedido',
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
                      'Aquí aparecerá tu historial de compras cuando completes tus primeros pedidos en ChipBook.',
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
                          _MiniTipPedido(
                            icon: Icons.shopping_cart_outlined,
                            text:
                                'Añade libros al carrito y finaliza tu compra para generar pedidos.',
                          ),
                          SizedBox(height: 12),
                          _MiniTipPedido(
                            icon: Icons.receipt_long_outlined,
                            text:
                                'Consulta aquí el resumen de cada pedido realizado.',
                          ),
                          SizedBox(height: 12),
                          _MiniTipPedido(
                            icon: Icons.auto_stories_outlined,
                            text:
                                'Lleva el control de tus compras y tu biblioteca adquirida.',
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

class _EmptyPedidosHeaderText extends StatelessWidget {
  const _EmptyPedidosHeaderText();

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
            'Tu historial de compras',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Gestiona tus pedidos con claridad',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Tus pedidos te permitirán revisar fácilmente lo que has comprado, consultar importes y mantener organizada tu actividad dentro de la tienda.',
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

class _EmptyPedidosHeaderIcon extends StatelessWidget {
  const _EmptyPedidosHeaderIcon();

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
          Icons.receipt_long_outlined,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _PedidosHeaderText extends StatelessWidget {
  final String cantidadTexto;

  const _PedidosHeaderText({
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
            'Pedidos realizados',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Tu historial de pedidos',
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

class _PedidosHeaderIcon extends StatelessWidget {
  const _PedidosHeaderIcon();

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
          Icons.inventory_2_outlined,
          size: 92,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _MiniTipPedido extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MiniTipPedido({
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