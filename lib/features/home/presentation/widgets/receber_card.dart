import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/cards/metric_card.dart';
import '../../../../../providers/dashboard_provider.dart';

class ReceberCard extends StatelessWidget {
  const ReceberCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return MetricCard(
      title: 'A Receber',
      value: dashboard.totalReceber,
      subtitle: 'Em aberto',
      icon: Icons.arrow_downward_rounded,
      color: AppColors.info,
      onTap: () {},
    );
  }
}
