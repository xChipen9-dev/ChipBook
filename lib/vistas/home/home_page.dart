import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../componentes/categorias_carousels_section.dart';
import '../../componentes/home_hero.dart';
import '../../componentes/libros_destacados_section.dart';
import '../../componentes/libros_destacados_slider.dart';
import '../../componentes/newsletter_block.dart';
import '../../componentes/section_block.dart';
import '../../core/ui/categoria_utils.dart';
import '../../providers/auth_provider.dart';
import '../../providers/carrito_provider.dart';
import '../../providers/favorito_provider.dart';
import '../../providers/libro_provider.dart';
import '../admin/admin_page.dart';
import '../auth/login_page.dart';
import '../carrito/carrito_page.dart';
import '../favoritos/favoritos_page.dart';
import '../libros/libro_page.dart';
import '../pedidos/pedidos_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _catalogoKey = GlobalKey();
  final Map<String, GlobalKey> _categorySectionKeys = {};

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final auth = context.read<AuthProvider>();
      final favoritoProvider = context.read<FavoritoProvider>();

      final userId = auth.user?.uid;
      if (userId != null && userId.isNotEmpty) {
        favoritoProvider.escucharFavoritos(userId);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final auth = context.read<AuthProvider>();
    final favoritoProvider = context.read<FavoritoProvider>();
    final userId = auth.user?.uid;

    if (userId != null && userId.isNotEmpty) {
      favoritoProvider.escucharFavoritos(userId);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollToCategory(String categoria) async {
    if (categoria == 'Todas') {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      return;
    }

    if (categoria == 'Catálogo completo') {
      final contextTarget = _catalogoKey.currentContext;
      if (contextTarget != null) {
        await Scrollable.ensureVisible(
          contextTarget,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          alignment: 0.05,
        );
      }
      return;
    }

    final key = _categorySectionKeys[categoria];
    final contextTarget = key?.currentContext;

    if (contextTarget != null) {
      await Scrollable.ensureVisible(
        contextTarget,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        alignment: 0.05,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final auth = context.watch<AuthProvider>();
    final carrito = context.watch<CarritoProvider>();
    final libroProvider = context.watch<LibroProvider>();

    final screenWidth = MediaQuery.of(context).size.width;
    final compact = screenWidth < 1100;

    final categoriasUnicas = categoriasUnicasNormalizadas(
      libroProvider.categorias.where((c) => c != 'Todas'),
    );

    final categoriasDinamicas = [
      'Todas',
      ...categoriasUnicas,
      'Catálogo completo',
    ];

    for (final categoria in categoriasUnicas) {
      _categorySectionKeys.putIfAbsent(categoria, () => GlobalKey());
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.only(bottom: 30),
          child: Column(
            children: [
              _TopBar(
                userName: user?.nombre ?? '',
                isAdmin: auth.isAdmin,
                totalItems: carrito.totalItems,
                compact: compact,
                categorias: categoriasDinamicas,
                onCategoryTap: _scrollToCategory,
                hasSession: user != null,
              ),
              const SizedBox(height: 18),
              const HomeHero(),
              const SizedBox(height: 20),
              const LibrosDestacadosSlider(),
              const SizedBox(height: 20),
              const LibrosDestacadosSection(),
              const SizedBox(height: 20),
              CategoriasCarouselsSection(
                sectionKeys: _categorySectionKeys,
              ),
              const SizedBox(height: 20),
              SectionBlock(
                key: _catalogoKey,
                title: 'Explora nuestro catálogo completo',
                subtitle:
                    'Encuentra libros por título, autor o categoría y descubre nuevas lecturas.',
                child: const LibroPage(),
              ),
              const SizedBox(height: 20),
              const NewsletterBlock(),
              const SizedBox(height: 20),
              const _FooterBlock(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String userName;
  final bool isAdmin;
  final int totalItems;
  final bool compact;
  final List<String> categorias;
  final ValueChanged<String> onCategoryTap;
  final bool hasSession;

  const _TopBar({
    required this.userName,
    required this.isAdmin,
    required this.totalItems,
    required this.compact,
    required this.categorias,
    required this.onCategoryTap,
    required this.hasSession,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFC),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 10),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: compact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Brand(),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ..._categories(),
                    ..._actions(context),
                  ],
                ),
              ],
            )
          : Row(
              children: [
                const _Brand(),
                const SizedBox(width: 20),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: _actions(context),
                ),
              ],
            ),
    );
  }

  List<Widget> _categories() {
    return categorias
        .map(
          (item) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => onCategoryTap(item),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: item == 'Todas'
                      ? const Color(0xFF23344D)
                      : const Color(0xFFF5EFE7),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: item == 'Todas'
                        ? const Color(0xFF23344D)
                        : const Color(0xFFE8E0D5),
                  ),
                ),
                child: Text(
                  item,
                  style: TextStyle(
                    color: item == 'Todas'
                        ? Colors.white
                        : const Color(0xFF23344D),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        )
        .toList();
  }

  List<Widget> _actions(BuildContext context) {
    final widgets = <Widget>[];

    if (isAdmin && hasSession) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AdminPage(),
                ),
              );
            },
            icon: const Icon(Icons.admin_panel_settings_outlined),
            label: const Text('Admin'),
          ),
        ),
      );
    }

    widgets.add(
      Padding(
        padding: const EdgeInsets.only(right: 8),
        child: CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFF5EFE7),
          child: IconButton(
            tooltip: 'Favoritos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoritosPage(),
                ),
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
        ),
      ),
    );

    widgets.add(
      Padding(
        padding: const EdgeInsets.only(right: 8),
        child: CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFF5EFE7),
          child: IconButton(
            tooltip: 'Pedidos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PedidosPage(),
                ),
              );
            },
            icon: const Icon(Icons.receipt_long_outlined),
          ),
        ),
      ),
    );

    widgets.add(
      Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFFC9975B),
            child: IconButton(
              tooltip: 'Carrito',
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CarritoPage(),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
          if (totalItems > 0)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$totalItems',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    widgets.add(const SizedBox(width: 12));

    if (hasSession) {
      widgets.add(
        Text(
          'Hola, $userName',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF23344D),
          ),
        ),
      );

      widgets.add(
        IconButton(
          tooltip: 'Cerrar sesión',
          onPressed: () {
            context.read<AuthProvider>().logout();
          },
          icon: const Icon(Icons.logout),
        ),
      );
    } else {
      widgets.add(
        InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginPage(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5EFE7),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFFE8E0D5)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.account_circle_outlined, color: Color(0xFF23344D)),
                SizedBox(width: 8),
                Text(
                  'Mi cuenta',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF23344D),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return widgets;
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF23344D),
                Color(0xFF506680),
              ],
            ),
          ),
          child: const Icon(
            Icons.menu_book_rounded,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'ChipBook',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFF23344D),
              ),
            ),
            Text(
              'Librería moderna online',
              style: TextStyle(
                color: Color(0xFF7B8794),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FooterBlock extends StatelessWidget {
  const _FooterBlock();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFC),
        borderRadius: BorderRadius.circular(28),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 900;

          return compact
              ? const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ChipBook',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF23344D),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tu librería digital premium para descubrir, guardar y comprar libros con estilo.',
                    ),
                    SizedBox(height: 18),
                    Text('© 2026 ChipBook'),
                  ],
                )
              : const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _FooterColumn(
                        title: 'ChipBook',
                        items: [
                          'Tu librería digital premium',
                          'Descubre nuevas lecturas',
                          'Compra con elegancia',
                        ],
                      ),
                    ),
                    Expanded(
                      child: _FooterColumn(
                        title: 'Soporte',
                        items: [
                          'Contacto',
                          'Ayuda',
                          'Términos y condiciones',
                        ],
                      ),
                    ),
                    Expanded(
                      child: _FooterColumn(
                        title: 'Extras',
                        items: [
                          'Favoritos',
                          'Historial de pedidos',
                          'Panel administrador',
                        ],
                      ),
                    ),
                    Expanded(
                      child: _FooterColumn(
                        title: 'Legal',
                        items: [
                          'Privacidad',
                          'Cookies',
                          '© 2026 ChipBook',
                        ],
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;

  const _FooterColumn({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF23344D),
          ),
        ),
        const SizedBox(height: 12),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              e,
              style: const TextStyle(
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ),
      ],
    );
  }
}