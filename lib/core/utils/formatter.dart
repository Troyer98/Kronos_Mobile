import 'package:intl/intl.dart';

class Formatter {
  Formatter._();

  static final _currencyFormat = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: 'R\$',
    decimalDigits: 2,
  );

  static final _numberFormat = NumberFormat('#,##0.##', 'pt_BR');
  static final _percentFormat = NumberFormat('0.00%', 'pt_BR');
  static final _dateFormat = DateFormat('dd/MM/yyyy', 'pt_BR');
  static final _dateTimeFormat = DateFormat('dd/MM/yyyy HH:mm', 'pt_BR');
  static final _timeFormat = DateFormat('HH:mm', 'pt_BR');

  /// Formata valor como moeda: R$ 1.234,56
  static String currency(double value) => _currencyFormat.format(value);

  /// Formata valor como moeda compacta: R$ 1,2K / R$ 1,2M
  static String currencyCompact(double value) {
    if (value.abs() >= 1000000) {
      return 'R\$ ${(value / 1000000).toStringAsFixed(1).replaceAll('.', ',')}M';
    }
    if (value.abs() >= 1000) {
      return 'R\$ ${(value / 1000).toStringAsFixed(1).replaceAll('.', ',')}K';
    }
    return currency(value);
  }

  /// Formata número decimal
  static String number(double value) => _numberFormat.format(value);

  /// Formata porcentagem
  static String percent(double value) => _percentFormat.format(value / 100);

  /// Formata data: dd/MM/yyyy
  static String date(DateTime date) => _dateFormat.format(date);

  /// Formata data e hora: dd/MM/yyyy HH:mm
  static String dateTime(DateTime dateTime) => _dateTimeFormat.format(dateTime);

  /// Formata hora: HH:mm
  static String time(DateTime dateTime) => _timeFormat.format(dateTime);

  /// Formata CPF: 000.000.000-00
  static String cpf(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 11) return value;
    return '${digits.substring(0, 3)}.${digits.substring(3, 6)}.${digits.substring(6, 9)}-${digits.substring(9)}';
  }

  /// Formata CNPJ: 00.000.000/0000-00
  static String cnpj(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 14) return value;
    return '${digits.substring(0, 2)}.${digits.substring(2, 5)}.${digits.substring(5, 8)}/${digits.substring(8, 12)}-${digits.substring(12)}';
  }

  /// Formata telefone: (00) 00000-0000
  static String phone(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 11) {
      return '(${digits.substring(0, 2)}) ${digits.substring(2, 7)}-${digits.substring(7)}';
    }
    if (digits.length == 10) {
      return '(${digits.substring(0, 2)}) ${digits.substring(2, 6)}-${digits.substring(6)}';
    }
    return value;
  }

  /// Formata CEP: 00000-000
  static String cep(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 8) return value;
    return '${digits.substring(0, 5)}-${digits.substring(5)}';
  }

  /// Formata horas: 8h 30min
  static String duration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours == 0) return '${minutes}min';
    if (minutes == 0) return '${hours}h';
    return '${hours}h ${minutes}min';
  }
}
