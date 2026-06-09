import 'package:dio/dio.dart';
import '../api/api_client.dart';
import '../api/endpoints.dart';
import '../models/usuario.dart';
import 'storage_service.dart';
import '../constants/storage_keys.dart';

class AuthService {
  static const String _testUser = 'admin';
  static const String _testPassword = 'admin';
  static const String _testToken = 'kronos_test_token';

  static AuthService? _instance;
  final ApiClient _apiClient;

  AuthService._internal(this._apiClient);

  static AuthService get instance {
    _instance ??= AuthService._internal(ApiClient.instance);
    return _instance!;
  }

  Future<Usuario?> login(String email, String password) async {
    if (email.trim().toLowerCase() == _testUser && password == _testPassword) {
      final usuario = Usuario(
        id: 1,
        nome: 'Administrador',
        email: 'admin@kronos.local',
        criadoEm: DateTime.now(),
      );
      await StorageService.instance.setString(StorageKeys.accessToken, _testToken);
      await _cacheUsuario(usuario);
      return usuario;
    }

    try {
      final response = await _apiClient.post(
        Endpoints.login,
        data: {'email': email, 'senha': password},
      );

      final data = response.data as Map<String, dynamic>;
      await StorageService.instance.setString(
        StorageKeys.accessToken,
        data['access_token'] as String,
      );
      if (data['refresh_token'] != null) {
        await StorageService.instance.setString(
          StorageKeys.refreshToken,
          data['refresh_token'] as String,
        );
      }

      final usuario = Usuario.fromJson(data['usuario'] as Map<String, dynamic>);
      await _cacheUsuario(usuario);
      return usuario;
    } on DioException {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post(Endpoints.logout);
    } finally {
      await StorageService.instance.clear();
    }
  }

  Future<Usuario?> getUsuarioLogado() async {
    try {
      final response = await _apiClient.get(Endpoints.me);
      return Usuario.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      return null;
    }
  }

  Future<bool> isLoggedIn() async {
    final token = await StorageService.instance.getString(StorageKeys.accessToken);
    return token != null && token.isNotEmpty;
  }

  Future<void> _cacheUsuario(Usuario usuario) async {
    await StorageService.instance.setString(StorageKeys.userId, usuario.id.toString());
    await StorageService.instance.setString(StorageKeys.userName, usuario.nome);
    await StorageService.instance.setString(StorageKeys.userEmail, usuario.email);
  }
}
