class Book {
  final String id;
  final String titulo;
  final String autor;
  final String descripcion;
  final double precio;
  final String categoria;
  final String imagenUrl;
  final int stock;
  final bool destacado;

  Book({
    required this.id,
    required this.titulo,
    required this.autor,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.imagenUrl,
    required this.stock,
    required this.destacado,
  });

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'autor': autor,
      'descripcion': descripcion,
      'precio': precio,
      'categoria': categoria,
      'imagenUrl': imagenUrl,
      'stock': stock,
      'destacado': destacado,
    };
  }

  factory Book.fromMap(String id, Map<String, dynamic> map) {
    return Book(
      id: id,
      titulo: map['titulo'] ?? '',
      autor: map['autor'] ?? '',
      descripcion: map['descripcion'] ?? '',
      precio: (map['precio'] ?? 0).toDouble(),
      categoria: map['categoria'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      stock: map['stock'] ?? 0,
      destacado: map['destacado'] ?? false,
    );
  }
}