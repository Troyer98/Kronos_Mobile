import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/cards/metric_card.dart';
import '../../../../../providers/dashboard_provider.dart';

class VendasCard extends StatelessWidget {
  const VendasCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return MetricCard(
      title: 'Vendas',
      value: dashboard.vendasHoje,
      subtitle: 'Hoje',
      icon: Icons.trending_up,
      color: AppColors.success,
      onTap: () {},
    );
  }
}
