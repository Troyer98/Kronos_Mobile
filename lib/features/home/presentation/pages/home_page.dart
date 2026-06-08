import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/dashboard_provider.dart';
import '../../../../routes/route_names.dart';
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
    final authProvider = context.watch<AuthProvider>();
    final dashProvider = context.watch<DashboardProvider>();
    final usuario = authProvider.usuario;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Olá, ${usuario?.nome.split(' ').first ?? 'Usuário'}!',
                style: AppTextStyles.appBarTitle),
            Text(
              'Dashboard',
              style: AppTextStyles.caption.copyWith(color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => Navigator.pushNamed(context, RouteNames.configuracoes),
          ),
        ],
      ),
      body: dashProvider.isLoading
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
            ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Pedidos'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Financeiro'),
          NavigationDestination(icon: Icon(Icons.schedule_outlined), label: 'Horas'),
          NavigationDestination(icon: Icon(Icons.menu_outlined), label: 'Menu'),
        ],
        onDestinationSelected: (index) {
          switch (index) {
            case 1:
              Navigator.pushNamed(context, RouteNames.pedidos);
            case 2:
              Navigator.pushNamed(context, RouteNames.financeiro);
            case 3:
              Navigator.pushNamed(context, RouteNames.apontamentoHoras);
            case 4:
              Navigator.pushNamed(context, RouteNames.programacao);
          }
        },
      ),
    );
  }
}
