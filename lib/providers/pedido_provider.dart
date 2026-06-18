import 'dart:async';

import 'package:flutter/material.dart';

import '../modelos/pedido.dart';
import '../servicios/pedido_servicio.dart';

class PedidoProvider extends ChangeNotifier {
  final PedidoServicio _pedidoServicio;

  List<Pedido> _pedidos = [];
  bool _isLoading = false;
  String? _error;

  List<Pedido> get pedidos => _pedidos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  StreamSubscription<List<Pedido>>? _subscription;

  PedidoProvider(this._pedidoServicio);

  void escucharPedidos(String userId) {
    _isLoading = true;
    notifyListeners();

    _subscription?.cancel();
    _subscription = _pedidoServicio.obtenerPedidosUsuario(userId).listen(
      (data) {
        _pedidos = data;
        _error = null;
        _isLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _pedidos = [];
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}