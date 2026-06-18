import 'dart:async';

import 'package:flutter/material.dart';

import '../modelos/libro.dart';
import '../servicios/favorito_servicio.dart';

class FavoritoProvider extends ChangeNotifier {
  final FavoritoServicio _favoritoServicio;

  List<String> _favoritosIds = [];
  bool _isLoading = false;

  List<String> get favoritosIds => _favoritosIds;
  bool get isLoading => _isLoading;

  StreamSubscription<List<String>>? _subscription;

  FavoritoProvider(this._favoritoServicio);

  void escucharFavoritos(String userId) {
    _isLoading = true;
    notifyListeners();

    _subscription?.cancel();
    _subscription = _favoritoServicio.obtenerIdsFavoritos(userId).listen((data) {
      _favoritosIds = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  bool esFavorito(String libroId) {
    return _favoritosIds.contains(libroId);
  }

  Future<void> toggleFavorito({
    required String userId,
    required Book libro,
  }) async {
    if (esFavorito(libro.id)) {
      await _favoritoServicio.eliminarFavorito(
        userId: userId,
        libroId: libro.id,
      );
    } else {
      await _favoritoServicio.agregarFavorito(
        userId: userId,
        libro: libro,
      );
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}