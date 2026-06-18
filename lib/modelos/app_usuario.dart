class AppUsuario {
  final String uid;
  final String nombre;
  final String email;
  final String role;

  AppUsuario({
    required this.uid,
    required this.nombre,
    required this.email,
    required this.role,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'nombre': nombre,
      'email': email,
      'role': role,
    };
  }

  factory AppUsuario.fromMap(Map<String, dynamic> map) {
    return AppUsuario(
      uid: map['uid'] ?? '',
      nombre: map['nombre'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'user',
    );
  }
}