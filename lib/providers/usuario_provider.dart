import 'package:flutter/foundation.dart';
import '../core/models/usuario.dart';
import '../core/services/storage_service.dart';
import '../core/constants/storage_keys.dart';

class UsuarioProvider extends ChangeNotifier {
  Usuario? _usuario;
  bool _isLoading = false;

  Usuario? get usuario => _usuario;
  bool get isLoading => _isLoading;

  void setUsuario(Usuario usuario) {
    _usuario = usuario;
    notifyListeners();
  }

  void clearUsuario() {
    _usuario = null;
    notifyListeners();
  }

  Future<void> loadFromStorage() async {
    final idStr = StorageService.instance.getString(StorageKeys.userId);
    final nome = StorageService.instance.getString(StorageKeys.userName);
    final email = StorageService.instance.getString(StorageKeys.userEmail);

    if (idStr != null && nome != null && email != null) {
      _usuario = Usuario(
        id: int.parse(idStr),
        nome: nome,
        email: email,
        criadoEm: DateTime.now(),
      );
      notifyListeners();
    }
  }

  bool hasPermission(String codigo) => _usuario?.hasPermission(codigo) ?? false;
}
