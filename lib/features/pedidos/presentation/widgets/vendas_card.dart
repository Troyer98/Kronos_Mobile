import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class VendasCard extends StatelessWidget {
  final String totalVendas;
  final int quantidadePedidos;

  const VendasCard({
    super.key,
    required this.totalVendas,
    required this.quantidadePedidos,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.trending_up, color: AppColors.success),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(totalVendas,
                    style: AppTextStyles.metricValue.copyWith(color: AppColors.success)),
                Text('$quantidadePedidos pedidos', style: AppTextStyles.caption),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
