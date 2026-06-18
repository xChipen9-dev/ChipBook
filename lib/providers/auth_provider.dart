import 'package:flutter/material.dart';

import '../modelos/app_usuario.dart';
import '../servicios/auth_servicio.dart';

class AuthProvider extends ChangeNotifier {
  final AuthServicio _authService;

  AppUsuario? _user;
  bool _isLoading = true;

  AppUsuario? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAdmin => _user?.role == 'admin';

  AuthProvider(this._authService) {
    _init();
  }

  Future<void> _init() async {
    _user = await _authService.getUsuarioActual();
    _isLoading = false;
    notifyListeners();
  }

  Future<String?> register({
    required String nombre,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final error = await _authService.register(
      nombre: nombre,
      email: email,
      password: password,
    );

    _user = await _authService.getUsuarioActual();

    _isLoading = false;
    notifyListeners();

    return error;
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final error = await _authService.login(
      email: email,
      password: password,
    );

    _user = await _authService.getUsuarioActual();

    _isLoading = false;
    notifyListeners();

    return error;
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }
}