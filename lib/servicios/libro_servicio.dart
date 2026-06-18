import 'package:cloud_firestore/cloud_firestore.dart';

import '../modelos/libro.dart';

class LibroServicio {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Book>> obtenerLibros() {
    return _firestore.collection('libros').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Book.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  Future<void> agregarLibro({
    required String titulo,
    required String autor,
    required String descripcion,
    required double precio,
    required String categoria,
    required String imagenUrl,
    required int stock,
    required bool destacado,
  }) async {
    await _firestore.collection('libros').add({
      'titulo': titulo,
      'autor': autor,
      'descripcion': descripcion,
      'precio': precio,
      'categoria': categoria,
      'imagenUrl': imagenUrl,
      'stock': stock,
      'destacado': destacado,
    });
  }

  Future<void> eliminarLibro(String id) async {
    await _firestore.collection('libros').doc(id).delete();
  }

  Future<void> actualizarLibro({
    required String id,
    required String titulo,
    required String autor,
    required String descripcion,
    required double precio,
    required String categoria,
    required String imagenUrl,
    required int stock,
    required bool destacado,
  }) async {
    await _firestore.collection('libros').doc(id).update({
      'titulo': titulo,
      'autor': autor,
      'descripcion': descripcion,
      'precio': precio,
      'categoria': categoria,
      'imagenUrl': imagenUrl,
      'stock': stock,
      'destacado': destacado,
    });
  }
}