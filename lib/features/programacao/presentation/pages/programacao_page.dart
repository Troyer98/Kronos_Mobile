import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/route_names.dart';

class ProgramacaoPage extends StatelessWidget {
  const ProgramacaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Programação')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Navegação', style: AppTextStyles.h4),
          const SizedBox(height: 12),
          _buildNavCard(
            context,
            title: 'Semana',
            subtitle: 'Programação semanal de produção',
            icon: Icons.view_week_outlined,
            route: RouteNames.semana,
          ),
          _buildNavCard(
            context,
            title: 'Produção',
            subtitle: 'Acompanhamento da produção',
            icon: Icons.factory_outlined,
            route: RouteNames.producao,
          ),
        ],
      ),
    );
  }

  Widget _buildNavCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String route,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, size: 28),
        title: Text(title, style: AppTextStyles.labelLarge),
        subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
