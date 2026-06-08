import 'package:flutter/foundation.dart';
import '../core/models/usuario.dart';
import '../core/services/auth_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.initial;
  Usuario? _usuario;
  String? _errorMessage;

  AuthStatus get status => _status;
  Usuario? get usuario => _usuario;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  Future<void> checkAuthStatus() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      final isLoggedIn = await AuthService.instance.isLoggedIn();
      if (isLoggedIn) {
        _usuario = await AuthService.instance.getUsuarioLogado();
        _status = _usuario != null
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated;
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } catch (_) {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _usuario = await AuthService.instance.login(email, password);
      _status = AuthStatus.authenticated;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = 'Usuário ou senha inválidos';
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await AuthService.instance.logout();
    _usuario = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
