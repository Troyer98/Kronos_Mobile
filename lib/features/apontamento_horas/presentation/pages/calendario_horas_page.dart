import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';

class CalendarioHorasPage extends StatefulWidget {
  const CalendarioHorasPage({super.key});

  @override
  State<CalendarioHorasPage> createState() => _CalendarioHorasPageState();
}

class _CalendarioHorasPageState extends State<CalendarioHorasPage> {
  DateTime _mesAtual = DateTime.now();
  DateTime? _diaSelecionado;

  List<DateTime> get _diasMes => KronosDateUtils.daysOfMonth(_mesAtual);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calendário de Horas')),
      body: Column(
        children: [
          _buildMesNavigator(),
          _buildDayHeaders(),
          _buildCalendar(),
          if (_diaSelecionado != null) ...[
            const Divider(),
            Expanded(child: _buildDiaDetalhe()),
          ] else
            const Expanded(child: Center(child: Text('Selecione um dia'))),
        ],
      ),
    );
  }

  Widget _buildMesNavigator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() =>
                _mesAtual = DateTime(_mesAtual.year, _mesAtual.month - 1)),
          ),
          Expanded(
            child: Text(
              '${KronosDateUtils.monthName(_mesAtual.month)} ${_mesAtual.year}',
              textAlign: TextAlign.center,
              style: AppTextStyles.h4,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() =>
                _mesAtual = DateTime(_mesAtual.year, _mesAtual.month + 1)),
          ),
        ],
      ),
    );
  }

  Widget _buildDayHeaders() {
    const days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: days.map((d) => Expanded(
          child: Center(
            child: Text(d, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600)),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildCalendar() {
    final diasMes = _diasMes;
    final primeiroDia = diasMes.first;
    final offsetInicio = primeiroDia.weekday - 1;
    final totalCelulas = offsetInicio + diasMes.length;
    final rows = (totalCelulas / 7).ceil();

    return SizedBox(
      height: rows * 44.0,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisExtent: 44,
        ),
        itemCount: rows * 7,
        itemBuilder: (context, index) {
          final diaIndex = index - offsetInicio;
          if (diaIndex < 0 || diaIndex >= diasMes.length) return const SizedBox.shrink();
          final dia = diasMes[diaIndex];
          final isHoje = KronosDateUtils.isSameDay(dia, DateTime.now());
          final isSelecionado = _diaSelecionado != null &&
              KronosDateUtils.isSameDay(dia, _diaSelecionado!);

          return GestureDetector(
            onTap: () => setState(() => _diaSelecionado = dia),
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: isSelecionado
                    ? AppColors.primary
                    : isHoje
                        ? AppColors.primary.withValues(alpha: 0.1)
                        : null,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${dia.day}',
                  style: TextStyle(
                    color: isSelecionado ? Colors.white : null,
                    fontWeight: isHoje ? FontWeight.bold : null,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDiaDetalhe() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Apontamentos - ${_diaSelecionado!.day}/${_diaSelecionado!.month}/${_diaSelecionado!.year}',
          style: AppTextStyles.labelLarge,
        ),
        const SizedBox(height: 8),
        const Center(child: Text('Nenhum apontamento')),
      ],
    );
  }
}
