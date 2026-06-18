import 'package:flutter/material.dart';

import '../modelos/carrito_item.dart';
import '../modelos/libro.dart';

class CarritoProvider extends ChangeNotifier {
  final Map<String, CarritoItem> _items = {};

  Map<String, CarritoItem> get items => _items;

  List<CarritoItem> get itemsList => _items.values.toList();

  int get totalItems {
    int total = 0;
    for (final item in _items.values) {
      total += item.cantidad;
    }
    return total;
  }

  double get totalPrecio {
    double total = 0;
    for (final item in _items.values) {
      total += item.subtotal;
    }
    return total;
  }

  bool contieneLibro(String libroId) {
    return _items.containsKey(libroId);
  }

  void agregarLibro(Book libro) {
    if (_items.containsKey(libro.id)) {
      _items[libro.id]!.cantidad++;
    } else {
      _items[libro.id] = CarritoItem(libro: libro);
    }
    notifyListeners();
  }

  void aumentarCantidad(String libroId) {
    if (_items.containsKey(libroId)) {
      _items[libroId]!.cantidad++;
      notifyListeners();
    }
  }

  void disminuirCantidad(String libroId) {
    if (!_items.containsKey(libroId)) return;

    if (_items[libroId]!.cantidad > 1) {
      _items[libroId]!.cantidad--;
    } else {
      _items.remove(libroId);
    }

    notifyListeners();
  }

  void eliminarLibro(String libroId) {
    _items.remove(libroId);
    notifyListeners();
  }

  void vaciarCarrito() {
    _items.clear();
    notifyListeners();
  }
}