import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/cards/metric_card.dart';
import '../../../../../providers/dashboard_provider.dart';

class PedidosCard extends StatelessWidget {
  const PedidosCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return MetricCard(
      title: 'Pedidos',
      value: dashboard.pedidosAbertos.toString(),
      subtitle: 'Em aberto',
      icon: Icons.receipt_long_outlined,
      color: AppColors.warning,
      onTap: () {},
    );
  }
}
