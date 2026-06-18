import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/libro_provider.dart';

class FiltrosLibros extends StatelessWidget {
  const FiltrosLibros({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibroProvider>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F5EF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE8E0D5)),
      ),
      child: Wrap(
        spacing: 14,
        runSpacing: 14,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 360,
            child: TextField(
              onChanged: provider.setBusqueda,
              decoration: InputDecoration(
                hintText: 'Buscar por título o autor',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: provider.busqueda.isNotEmpty
                    ? IconButton(
                        onPressed: () => provider.setBusqueda(''),
                        icon: const Icon(Icons.close),
                      )
                    : null,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE8E0D5)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: provider.categoriaSeleccionada,
                borderRadius: BorderRadius.circular(18),
                items: provider.categorias.map((categoria) {
                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    provider.setCategoria(value);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}