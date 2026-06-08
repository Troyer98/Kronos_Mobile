class StorageKeys {
  StorageKeys._();

  // Auth
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';

  // Usuário
  static const String userId = 'user_id';
  static const String userName = 'user_name';
  static const String userEmail = 'user_email';
  static const String userAvatar = 'user_avatar';

  // Empresa
  static const String empresaId = 'empresa_id';
  static const String empresaNome = 'empresa_nome';
  static const String filialId = 'filial_id';
  static const String filialNome = 'filial_nome';

  // Preferências
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String fontSize = 'font_size';

  // Cache
  static const String lastSync = 'last_sync';
  static const String menuCache = 'menu_cache';
}
