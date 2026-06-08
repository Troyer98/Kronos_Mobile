class KronosDateUtils {
  KronosDateUtils._();

  /// Retorna o início da semana (segunda-feira) de uma data
  static DateTime startOfWeek(DateTime date) {
    final weekday = date.weekday;
    return DateTime(date.year, date.month, date.day - (weekday - 1));
  }

  /// Retorna o fim da semana (domingo) de uma data
  static DateTime endOfWeek(DateTime date) {
    final weekday = date.weekday;
    return DateTime(date.year, date.month, date.day + (7 - weekday), 23, 59, 59);
  }

  /// Retorna o início do mês de uma data
  static DateTime startOfMonth(DateTime date) => DateTime(date.year, date.month);

  /// Retorna o fim do mês de uma data
  static DateTime endOfMonth(DateTime date) =>
      DateTime(date.year, date.month + 1, 0, 23, 59, 59);

  /// Retorna todos os dias de uma semana
  static List<DateTime> daysOfWeek(DateTime date) {
    final start = startOfWeek(date);
    return List.generate(7, (i) => start.add(Duration(days: i)));
  }

  /// Retorna todos os dias de um mês
  static List<DateTime> daysOfMonth(DateTime date) {
    final start = startOfMonth(date);
    final end = endOfMonth(date);
    final days = end.day;
    return List.generate(days, (i) => DateTime(start.year, start.month, i + 1));
  }

  /// Verifica se duas datas são o mesmo dia
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Verifica se uma data está dentro de um intervalo
  static bool isBetween(DateTime date, DateTime start, DateTime end) =>
      date.isAfter(start.subtract(const Duration(seconds: 1))) &&
      date.isBefore(end.add(const Duration(seconds: 1)));

  /// Retorna a diferença em dias úteis entre duas datas
  static int businessDaysBetween(DateTime start, DateTime end) {
    int count = 0;
    DateTime current = start;
    while (current.isBefore(end)) {
      if (current.weekday != DateTime.saturday &&
          current.weekday != DateTime.sunday) {
        count++;
      }
      current = current.add(const Duration(days: 1));
    }
    return count;
  }

  /// Retorna o nome do mês em português
  static String monthName(int month) {
    const months = [
      'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
      'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
    ];
    return months[month - 1];
  }

  /// Retorna o nome abreviado do dia da semana
  static String weekDayName(int weekday, {bool abbreviated = false}) {
    const full = ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado', 'Domingo'];
    const abbr = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    return abbreviated ? abbr[weekday - 1] : full[weekday - 1];
  }

  /// Formata intervalo de datas como string
  static String formatRange(DateTime start, DateTime end) {
    final startStr =
        '${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')}';
    final endStr =
        '${end.day.toString().padLeft(2, '0')}/${end.month.toString().padLeft(2, '0')}/${end.year}';
    return '$startStr - $endStr';
  }
}
