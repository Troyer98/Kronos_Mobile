import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class JornadaCard extends StatelessWidget {
  final String funcionario;
  final String data;
  final String? entrada;
  final String? saida;
  final String? horasTrabalhadas;
  final bool completo;
  final VoidCallback? onTap;

  const JornadaCard({
    super.key,
    required this.funcionario,
    required this.data,
    this.entrada,
    this.saida,
    this.horasTrabalhadas,
    this.completo = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(funcionario, style: AppTextStyles.labelLarge),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: completo
                          ? AppColors.success.withValues(alpha: 0.1)
                          : AppColors.warning.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      completo ? 'Completo' : 'Em andamento',
                      style: TextStyle(
                        color: completo ? AppColors.success : AppColors.warning,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(data, style: AppTextStyles.bodySmall),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTimeItem('Entrada', entrada ?? '--:--', Icons.login),
                  _buildTimeItem('Saída', saida ?? '--:--', Icons.logout),
                  _buildTimeItem(
                    'Horas',
                    horasTrabalhadas ?? '--:--',
                    Icons.schedule,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeItem(String label, String value, IconData icon, {Color? color}) {
    return Column(
      children: [
        Icon(icon, size: 16, color: color ?? AppColors.textSecondary),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.w600, color: color, fontSize: 13)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
