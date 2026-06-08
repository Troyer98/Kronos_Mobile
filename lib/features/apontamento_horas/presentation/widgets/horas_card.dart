import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class HorasCard extends StatelessWidget {
  final String funcionario;
  final String horasTrabalhadas;
  final String horasPrevistas;
  final double progresso;
  final VoidCallback? onTap;

  const HorasCard({
    super.key,
    required this.funcionario,
    required this.horasTrabalhadas,
    required this.horasPrevistas,
    required this.progresso,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(funcionario, style: AppTextStyles.labelLarge),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$horasTrabalhadas / $horasPrevistas', style: AppTextStyles.bodySmall),
                  Text('${(progresso * 100).toStringAsFixed(0)}%',
                      style: TextStyle(
                        color: progresso >= 1.0 ? AppColors.success : AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      )),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: progresso.clamp(0.0, 1.0),
                backgroundColor: AppColors.divider,
                valueColor: AlwaysStoppedAnimation<Color>(
                    progresso >= 1.0 ? AppColors.success : AppColors.primary),
                minHeight: 5,
                borderRadius: BorderRadius.circular(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
