class AppConstants {
  AppConstants._();

  static const String appName = 'Kronos ERP';
  static const String appVersion = '1.0.0';

  // API
  // Local development: 'http://localhost:8080/v1'
  // Production: 'https://api.kronos.com.br/v1'
  static const String baseUrl = 'http://localhost:8080/v1';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts (ms)
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Cache
  static const int cacheDurationDays = 1;

  // Date formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';

  // Currency
  static const String currencySymbol = 'R\$';
  static const String currencyLocale = 'pt_BR';

  // Regex
  static const String cpfPattern = r'^\d{3}\.\d{3}\.\d{3}-\d{2}$';
  static const String cnpjPattern = r'^\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}$';
  static const String phonePattern = r'^\(\d{2}\)\s\d{4,5}-\d{4}$';
  static const String cepPattern = r'^\d{5}-\d{3}$';
}
