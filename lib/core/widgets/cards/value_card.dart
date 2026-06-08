import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class ValueCard extends StatelessWidget {
  final String title;
  final String value;
  final String? previousValue;
  final double? variationPercent;
  final Color? color;
  final IconData? icon;
  final VoidCallback? onTap;

  const ValueCard({
    super.key,
    required this.title,
    required this.value,
    this.previousValue,
    this.variationPercent,
    this.color,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = color ?? AppColors.primary;
    final isPositive = (variationPercent ?? 0) >= 0;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [cardColor, cardColor.withValues(alpha: 0.8)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title,
                      style:
                          AppTextStyles.labelMedium.copyWith(color: Colors.white70)),
                  if (icon != null) Icon(icon, color: Colors.white70, size: 18),
                ],
              ),
              const SizedBox(height: 8),
              Text(value,
                  style: AppTextStyles.metricValue.copyWith(color: Colors.white)),
              if (variationPercent != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      isPositive ? Icons.trending_up : Icons.trending_down,
                      color: isPositive ? Colors.greenAccent : Colors.redAccent,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${variationPercent!.abs().toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: isPositive ? Colors.greenAccent : Colors.redAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (previousValue != null) ...[
                      const SizedBox(width: 4),
                      Text('vs $previousValue',
                          style: const TextStyle(color: Colors.white54, fontSize: 11)),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
