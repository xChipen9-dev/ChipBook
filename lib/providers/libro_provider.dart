import 'dart:async';

import 'package:flutter/material.dart';

import '../modelos/libro.dart';
import '../servicios/libro_servicio.dart';

class LibroProvider extends ChangeNotifier {
  final LibroServicio _libroServicio;

  List<Book> _libros = [];
  bool _isLoading = true;
  String? _error;

  String _busqueda = '';
  String _categoriaSeleccionada = 'Todas';

  List<Book> get libros => _libros;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String get busqueda => _busqueda;
  String get categoriaSeleccionada => _categoriaSeleccionada;

  StreamSubscription<List<Book>>? _librosSubscription;

  LibroProvider(this._libroServicio) {
    _listenLibros();
  }

  void _listenLibros() {
    _librosSubscription = _libroServicio.obtenerLibros().listen(
      (data) {
        _libros = data;
        _error = null;
        _isLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _libros = [];
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void setBusqueda(String value) {
    _busqueda = value.toLowerCase().trim();
    notifyListeners();
  }

  void setCategoria(String value) {
    _categoriaSeleccionada = value;
    notifyListeners();
  }

  List<String> get categorias {
    final setCategorias = <String>{'Todas'};
    for (final libro in _libros) {
      if (libro.categoria.trim().isNotEmpty) {
        setCategorias.add(libro.categoria);
      }
    }
    return setCategorias.toList();
  }

  List<Book> get librosFiltrados {
    return _libros.where((libro) {
      final coincideBusqueda =
          _busqueda.isEmpty ||
          libro.titulo.toLowerCase().contains(_busqueda) ||
          libro.autor.toLowerCase().contains(_busqueda);

      final coincideCategoria =
          _categoriaSeleccionada == 'Todas' ||
          libro.categoria == _categoriaSeleccionada;

      return coincideBusqueda && coincideCategoria;
    }).toList();
  }

  List<Book> get librosDestacados {
    final destacados = _libros.where((libro) => libro.destacado).toList();
    return destacados.take(4).toList();
  }

  @override
  void dispose() {
    _librosSubscription?.cancel();
    super.dispose();
  }
}