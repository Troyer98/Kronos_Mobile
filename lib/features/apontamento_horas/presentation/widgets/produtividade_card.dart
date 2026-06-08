import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ProdutividadeCard extends StatelessWidget {
  final String setor;
  final double percentual;
  final double meta;
  final String? periodo;

  const ProdutividadeCard({
    super.key,
    required this.setor,
    required this.percentual,
    required this.meta,
    this.periodo,
  });

  Color get _color {
    if (percentual >= meta) return AppColors.success;
    if (percentual >= meta * 0.8) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(setor, style: AppTextStyles.labelLarge),
                if (periodo != null) Text(periodo!, style: AppTextStyles.caption),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: percentual / 100,
                    backgroundColor: _color.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(_color),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${percentual.toStringAsFixed(1)}%',
                  style: TextStyle(color: _color, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text('Meta: ${meta.toStringAsFixed(0)}%', style: AppTextStyles.caption),
          ],
        ),
      ),
    );
  }
}
