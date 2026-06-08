extension StringExtension on String {
  /// Capitaliza a primeira letra
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';

  /// Capitaliza a primeira letra de cada palavra
  String get titleCase => split(' ').map((w) => w.capitalize).join(' ');

  /// Remove espaços extras e normaliza
  String get normalized => trim().replaceAll(RegExp(r'\s+'), ' ');

  /// Remove caracteres não numéricos
  String get onlyNumbers => replaceAll(RegExp(r'\D'), '');

  /// Remove acentos e caracteres especiais
  String get withoutAccents {
    const accents = 'ÀÁÂÃÄàáâãäÈÉÊËèéêëÌÍÎÏìíîïÒÓÔÕÖòóôõöÙÚÛÜùúûüÝýÑñÇç';
    const withoutAcc = 'AAAAAaaaaaeEEEeeeeIIIIiiiiOOOOOoooooUUUUuuuuYyNnCc';
    var result = this;
    for (var i = 0; i < accents.length; i++) {
      result = result.replaceAll(accents[i], withoutAcc[i]);
    }
    return result;
  }

  /// Verifica se é um e-mail válido
  bool get isValidEmail =>
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(this);

  /// Verifica se é um CPF válido (formato: 000.000.000-00)
  bool get isValidCpf =>
      RegExp(r'^\d{3}\.\d{3}\.\d{3}-\d{2}$').hasMatch(this);

  /// Verifica se é um CNPJ válido (formato: 00.000.000/0000-00)
  bool get isValidCnpj =>
      RegExp(r'^\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}$').hasMatch(this);

  /// Verifica se é um telefone válido
  bool get isValidPhone =>
      RegExp(r'^\(\d{2}\)\s\d{4,5}-\d{4}$').hasMatch(this);

  /// Verifica se é um CEP válido
  bool get isValidCep => RegExp(r'^\d{5}-\d{3}$').hasMatch(this);

  /// Retorna true se a string não está vazia após trim
  bool get hasContent => trim().isNotEmpty;

  /// Trunca a string com reticências
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - ellipsis.length)}$ellipsis';
  }

  /// Converte para double ou null
  double? toDoubleOrNull() => double.tryParse(replaceAll(',', '.'));

  /// Converte para int ou null
  int? toIntOrNull() => int.tryParse(onlyNumbers);
}

extension StringNullableExtension on String? {
  /// Retorna string vazia se nulo
  String get orEmpty => this ?? '';

  /// Retorna true se é nulo ou vazio
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Retorna true se não é nulo e não está vazio
  bool get hasContent => !isNullOrEmpty;
}
