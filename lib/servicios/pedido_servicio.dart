import 'package:cloud_firestore/cloud_firestore.dart';

import '../modelos/pedido.dart';

class PedidoServicio {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> guardarPedido({
    required String userId,
    required String userNombre,
    required List<Map<String, dynamic>> items,
    required double total,
    required String fecha,
  }) async {
    await _firestore.collection('pedidos').add({
      'userId': userId,
      'userNombre': userNombre,
      'items': items,
      'total': total,
      'fecha': fecha,
    });
  }

  Stream<List<Pedido>> obtenerPedidosUsuario(String userId) {
    return _firestore
        .collection('pedidos')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final pedidos = snapshot.docs
          .map((doc) => Pedido.fromMap(doc.id, doc.data()))
          .toList();

      pedidos.sort((a, b) => b.fecha.compareTo(a.fecha));
      return pedidos;
    });
  }
}