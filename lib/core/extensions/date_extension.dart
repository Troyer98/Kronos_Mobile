extension DateExtension on DateTime {
  /// Retorna true se a data é hoje
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Retorna true se a data é ontem
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  /// Retorna true se a data é amanhã
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  /// Retorna true se a data está no passado
  bool get isPast => isBefore(DateTime.now());

  /// Retorna true se a data está no futuro
  bool get isFuture => isAfter(DateTime.now());

  /// Retorna o início do dia (00:00:00)
  DateTime get startOfDay => DateTime(year, month, day);

  /// Retorna o fim do dia (23:59:59)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  /// Retorna o início da semana (segunda-feira)
  DateTime get startOfWeek {
    final weekday = this.weekday;
    return subtract(Duration(days: weekday - 1)).startOfDay;
  }

  /// Retorna o fim da semana (domingo)
  DateTime get endOfWeek {
    final weekday = this.weekday;
    return add(Duration(days: 7 - weekday)).endOfDay;
  }

  /// Retorna o início do mês
  DateTime get startOfMonth => DateTime(year, month, 1);

  /// Retorna o fim do mês
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59, 999);

  /// Formata como dd/MM/yyyy
  String get formatted => '$day'.padLeft(2, '0') + '/' + '$month'.padLeft(2, '0') + '/$year';

  /// Formata como dd/MM/yyyy HH:mm
  String get formattedWithTime =>
      '$formatted ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  /// Formata no padrão da API: yyyy-MM-dd
  String get apiFormat =>
      '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';

  /// Retorna descrição relativa (hoje, ontem, amanhã ou data formatada)
  String get relativeDescription {
    if (isToday) return 'Hoje';
    if (isYesterday) return 'Ontem';
    if (isTomorrow) return 'Amanhã';
    return formatted;
  }

  /// Diferença em dias em relação a outra data
  int differenceInDays(DateTime other) => difference(other).inDays.abs();
}
