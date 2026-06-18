String normalizarCategoria(String categoria) {
  final c = categoria.trim().toLowerCase();

  switch (c) {
    case 'clasico':
    case 'clásico':
      return 'Clásico';

    case 'distopia':
    case 'distopía':
      return 'Distopía';

    case 'psicologia':
    case 'psicología':
      return 'Psicología';

    case 'novela y fantasia':
    case 'novela y fantasía':
      return 'Novela y Fantasía';

    case 'true crime':
      return 'True Crime';

    case 'juvenil':
      return 'Juvenil';

    case 'auschwitz':
      return 'Auschwitz';

    case 'finanzas':
      return 'Finanzas';

    default:
      final texto = categoria.trim();
      if (texto.isEmpty) return texto;
      return texto[0].toUpperCase() + texto.substring(1);
  }
}

List<String> categoriasUnicasNormalizadas(Iterable<String> categorias) {
  final resultado = <String>{};

  for (final categoria in categorias) {
    resultado.add(normalizarCategoria(categoria));
  }

  return resultado.toList();
}