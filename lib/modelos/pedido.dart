class Pedido {
  final String id;
  final String userId;
  final String userNombre;
  final List<Map<String, dynamic>> items;
  final double total;
  final String fecha;

  Pedido({
    required this.id,
    required this.userId,
    required this.userNombre,
    required this.items,
    required this.total,
    required this.fecha,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userNombre': userNombre,
      'items': items,
      'total': total,
      'fecha': fecha,
    };
  }

  factory Pedido.fromMap(String id, Map<String, dynamic> map) {
    return Pedido(
      id: id,
      userId: map['userId'] ?? '',
      userNombre: map['userNombre'] ?? '',
      items: List<Map<String, dynamic>>.from(map['items'] ?? []),
      total: (map['total'] ?? 0).toDouble(),
      fecha: map['fecha'] ?? '',
    );
  }
}