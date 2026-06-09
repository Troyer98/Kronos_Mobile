import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../providers/dashboard_provider.dart';
import '../widgets/vendas_card.dart';
import '../widgets/receber_card.dart';
import '../widgets/pagar_card.dart';
import '../widgets/pedidos_card.dart';
import '../widgets/horas_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashProvider = context.watch<DashboardProvider>();

    final bodyContent = dashProvider.isLoading
        ? const Center(child: CircularProgressIndicator())
        : RefreshIndicator(
            onRefresh: () => context.read<DashboardProvider>().loadDashboard(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Resumo do Dia', style: AppTextStyles.h4),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.2,
                    children: const [
                      VendasCard(),
                      ReceberCard(),
                      PagarCard(),
                      PedidosCard(),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const HorasCard(),
                ],
              ),
            ),
          );

    return AppShell(
      title: 'Dashboard',
      subtitle: 'Bem-vindo ao Kronos',
      child: bodyContent,
    );
  }
}
