import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/libro_provider.dart';
import 'libro_card.dart';

class LibrosDestacadosSection extends StatelessWidget {
  const LibrosDestacadosSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibroProvider>();
    final destacados = provider.librosDestacados;

    if (provider.isLoading || destacados.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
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
          const Text(
            'Libros destacados',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Color(0xFF23344D),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Una selección especial de títulos recomendados para descubrir ahora.',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF6B7280),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 4;

              if (constraints.maxWidth < 1280) crossAxisCount = 3;
              if (constraints.maxWidth < 920) crossAxisCount = 2;
              if (constraints.maxWidth < 640) crossAxisCount = 1;

              return GridView.builder(
                itemCount: destacados.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.62,
                ),
                itemBuilder: (context, index) {
                  return LibroCard(libro: destacados[index]);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}