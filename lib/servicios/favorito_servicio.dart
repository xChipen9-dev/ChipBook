import 'package:cloud_firestore/cloud_firestore.dart';

import '../modelos/libro.dart';

class FavoritoServicio {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<String>> obtenerIdsFavoritos(String userId) {
    return _firestore
        .collection('favoritos')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => doc['libroId'] as String).toList();
    });
  }

  Future<void> agregarFavorito({
    required String userId,
    required Book libro,
  }) async {
    await _firestore.collection('favoritos').add({
      'userId': userId,
      'libroId': libro.id,
      'titulo': libro.titulo,
      'autor': libro.autor,
      'precio': libro.precio,
      'categoria': libro.categoria,
      'imagenUrl': libro.imagenUrl,
    });
  }

  Future<void> eliminarFavorito({
    required String userId,
    required String libroId,
  }) async {
    final query = await _firestore
        .collection('favoritos')
        .where('userId', isEqualTo: userId)
        .where('libroId', isEqualTo: libroId)
        .get();

    for (final doc in query.docs) {
      await doc.reference.delete();
    }
  }
}