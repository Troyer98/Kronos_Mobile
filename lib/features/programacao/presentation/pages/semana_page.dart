import 'package:flutter/material.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/date_utils.dart';

class SemanaPage extends StatefulWidget {
  const SemanaPage({super.key});

  @override
  State<SemanaPage> createState() => _SemanaPageState();
}

class _SemanaPageState extends State<SemanaPage> {
  DateTime _semanaAtual = DateTime.now();

  List<DateTime> get _diasSemana => KronosDateUtils.daysOfWeek(_semanaAtual);

  void _semanaAnterior() => setState(() => _semanaAtual = _semanaAtual.subtract(const Duration(days: 7)));
  void _proximaSemana() => setState(() => _semanaAtual = _semanaAtual.add(const Duration(days: 7)));

  @override
  Widget build(BuildContext context) {
    final dias = _diasSemana;

    return Scaffold(
      appBar: AppBar(title: const Text('Programação Semanal')),
      body: Column(
        children: [
          _buildWeekNavigator(dias),
          Expanded(child: _buildWeekContent(dias)),
        ],
      ),
    );
  }

  Widget _buildWeekNavigator(List<DateTime> dias) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.chevron_left), onPressed: _semanaAnterior),
          Expanded(
            child: Text(
              KronosDateUtils.formatRange(dias.first, dias.last),
              textAlign: TextAlign.center,
              style: AppTextStyles.labelLarge,
            ),
          ),
          IconButton(icon: const Icon(Icons.chevron_right), onPressed: _proximaSemana),
        ],
      ),
    );
  }

  Widget _buildWeekContent(List<DateTime> dias) {
    return ListView.builder(
      itemCount: dias.length,
      itemBuilder: (context, index) {
        final dia = dias[index];
        final isToday = KronosDateUtils.isSameDay(dia, DateTime.now());
        return ExpansionTile(
          title: Text(
            '${KronosDateUtils.weekDayName(dia.weekday)} - ${dia.day}/${dia.month}',
            style: isToday
                ? AppTextStyles.labelLarge.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  )
                : AppTextStyles.labelLarge,
          ),
          children: const [
            ListTile(
              title: Text('Nenhuma programação para este dia'),
              dense: true,
            ),
          ],
        );
      },
    );
  }
}
