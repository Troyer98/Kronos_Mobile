import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../providers/dashboard_provider.dart';

class HorasCard extends StatelessWidget {
  const HorasCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.schedule_outlined, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text('Horas Trabalhadas', style: AppTextStyles.h4),
                const Spacer(),
                Text('Hoje', style: AppTextStyles.bodySmall),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildHoraItem('Trabalhadas', dashboard.horasTrabalhadasHoje, AppColors.success),
                _buildHoraItem('Previstas', dashboard.horasPrevistasHoje, AppColors.info),
                _buildHoraItem('Extras', dashboard.horasExtrasHoje, AppColors.warning),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHoraItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
