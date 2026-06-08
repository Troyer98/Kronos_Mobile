import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/cards/metric_card.dart';
import '../../../../../providers/dashboard_provider.dart';

class PagarCard extends StatelessWidget {
  const PagarCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return MetricCard(
      title: 'A Pagar',
      value: dashboard.totalPagar,
      subtitle: 'Em aberto',
      icon: Icons.arrow_upward_rounded,
      color: AppColors.error,
      onTap: () {},
    );
  }
}
