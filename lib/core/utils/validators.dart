class Validators {
  Validators._();

  /// Campo obrigatório
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Campo obrigatório';
    return null;
  }

  /// E-mail válido
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Campo obrigatório';
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) return 'E-mail inválido';
    return null;
  }

  /// Senha com mínimo de caracteres
  static String? Function(String?) password({int minLength = 6}) {
    return (String? value) {
      if (value == null || value.isEmpty) return 'Campo obrigatório';
      if (value.length < minLength) return 'Mínimo de $minLength caracteres';
      return null;
    };
  }

  /// CPF válido
  static String? cpf(String? value) {
    if (value == null || value.trim().isEmpty) return 'Campo obrigatório';
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 11) return 'CPF inválido';
    if (RegExp(r'^(\d)\1{10}$').hasMatch(digits)) return 'CPF inválido';

    int sum = 0;
    for (int i = 0; i < 9; i++) {
      sum += int.parse(digits[i]) * (10 - i);
    }
    int remainder = (sum * 10) % 11;
    if (remainder == 10 || remainder == 11) remainder = 0;
    if (remainder != int.parse(digits[9])) return 'CPF inválido';

    sum = 0;
    for (int i = 0; i < 10; i++) {
      sum += int.parse(digits[i]) * (11 - i);
    }
    remainder = (sum * 10) % 11;
    if (remainder == 10 || remainder == 11) remainder = 0;
    if (remainder != int.parse(digits[10])) return 'CPF inválido';

    return null;
  }

  /// CNPJ válido
  static String? cnpj(String? value) {
    if (value == null || value.trim().isEmpty) return 'Campo obrigatório';
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 14) return 'CNPJ inválido';
    if (RegExp(r'^(\d)\1{13}$').hasMatch(digits)) return 'CNPJ inválido';

    List<int> weights1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    int sum = 0;
    for (int i = 0; i < 12; i++) {
      sum += int.parse(digits[i]) * weights1[i];
    }
    int remainder = sum % 11;
    int digit1 = remainder < 2 ? 0 : 11 - remainder;
    if (digit1 != int.parse(digits[12])) return 'CNPJ inválido';

    List<int> weights2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    sum = 0;
    for (int i = 0; i < 13; i++) {
      sum += int.parse(digits[i]) * weights2[i];
    }
    remainder = sum % 11;
    int digit2 = remainder < 2 ? 0 : 11 - remainder;
    if (digit2 != int.parse(digits[13])) return 'CNPJ inválido';

    return null;
  }

  /// Tamanho mínimo
  static String? Function(String?) minLength(int min) {
    return (String? value) {
      if (value == null || value.isEmpty) return 'Campo obrigatório';
      if (value.length < min) return 'Mínimo de $min caracteres';
      return null;
    };
  }

  /// Tamanho máximo
  static String? Function(String?) maxLength(int max) {
    return (String? value) {
      if (value != null && value.length > max) return 'Máximo de $max caracteres';
      return null;
    };
  }

  /// Combina múltiplos validadores
  static String? Function(String?) compose(
    List<String? Function(String?)> validators,
  ) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}
