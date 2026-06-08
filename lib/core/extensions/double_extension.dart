extension DoubleExtension on double {
  /// Formata como moeda (R$ 1.234,56)
  String get toCurrency {
    final parts = toStringAsFixed(2).split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    return 'R\$ $intPart,${parts[1]}';
  }

  /// Formata como porcentagem (12,50%)
  String get toPercent => '${toStringAsFixed(2).replaceAll('.', ',')}%';

  /// Formata com casas decimais e separador brasileiro
  String toDecimal([int decimals = 2]) =>
      toStringAsFixed(decimals).replaceAll('.', ',');

  /// Arredonda para N casas decimais
  double roundTo(int decimals) {
    final factor = 10.0 * decimals;
    return (this * factor).round() / factor;
  }

  /// Retorna true se o valor é positivo
  bool get isPositive => this > 0;

  /// Retorna true se o valor é negativo
  bool get isNegative => this < 0;

  /// Retorna true se o valor é zero
  bool get isZero => this == 0;

  /// Retorna o valor absoluto
  double get abs => this < 0 ? -this : this;
}

extension DoubleNullableExtension on double? {
  /// Retorna 0.0 se nulo
  double get orZero => this ?? 0.0;

  /// Formata como moeda ou '-' se nulo
  String get toCurrencyOrDash => this?.toCurrency ?? '-';
}
