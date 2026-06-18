import 'libro.dart';

class CarritoItem {
  final Book libro;
  int cantidad;

  CarritoItem({
    required this.libro,
    this.cantidad = 1,
  });

  double get subtotal => libro.precio * cantidad;
}