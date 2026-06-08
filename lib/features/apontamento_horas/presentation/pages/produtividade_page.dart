import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ProdutividadePage extends StatefulWidget {
  const ProdutividadePage({super.key});

  @override
  State<ProdutividadePage> createState() => _ProdutividadePageState();
}

class _ProdutividadePageState extends State<ProdutividadePage> {
  String _periodo = 'semana';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produtividade')),
      body: Column(
        children: [
          _buildPeriodoSelector(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildMetricasCard(),
                const SizedBox(height: 16),
                Text('Por Setor', style: AppTextStyles.h4),
                const SizedBox(height: 8),
                _buildSetorItem('Corte', 95.2, AppColors.info),
                _buildSetorItem('Costura', 88.7, AppColors.success),
                _buildSetorItem('Acabamento', 72.1, AppColors.warning),
                _buildSetorItem('Expedição', 91.4, AppColors.secondary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodoSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: 'dia', label: Text('Dia')),
          ButtonSegment(value: 'semana', label: Text('Semana')),
          ButtonSegment(value: 'mes', label: Text('Mês')),
        ],
        selected: {_periodo},
        onSelectionChanged: (s) => setState(() => _periodo = s.first),
      ),
    );
  }

  Widget _buildMetricasCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Média Geral', style: AppTextStyles.h4),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetric('Eficiência', '87%', AppColors.success),
                _buildMetric('Meta', '90%', AppColors.primary),
                _buildMetric('Variação', '-3%', AppColors.error),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }

  Widget _buildSetorItem(String setor, double percentual, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(setor, style: AppTextStyles.labelLarge),
                Text('${percentual.toStringAsFixed(1)}%',
                    style: TextStyle(fontWeight: FontWeight.bold, color: color)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: percentual / 100,
              backgroundColor: color.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
          ],
        ),
      ),
    );
  }
}
