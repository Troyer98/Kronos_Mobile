/// Database configuration constants
class DatabaseConfig {
  DatabaseConfig._();

  static const String host = String.fromEnvironment(
    'DB_HOST',
    defaultValue: '148.72.155.7',
  );

  static const int port = int.fromEnvironment(
    'DB_PORT',
    defaultValue: 3306,
  );

  static const String user = String.fromEnvironment(
    'DB_USER',
    defaultValue: 'bortelli_01',
  );

  static const String password = String.fromEnvironment(
    'DB_PASSWORD',
    defaultValue: 'bortelli2026',
  );

  static const String database = String.fromEnvironment(
    'DB_NAME',
    defaultValue: 'bortelli_kronos',
  );

  /// Connection string for reference
  static String get connectionString =>
      'mysql://$user:$password@$host:$port/$database';
}
