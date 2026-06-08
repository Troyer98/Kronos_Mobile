import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/route_names.dart';

class ApontamentosPage extends StatefulWidget {
  const ApontamentosPage({super.key});

  @override
  State<ApontamentosPage> createState() => _ApontamentosPageState();
}

class _ApontamentosPageState extends State<ApontamentosPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apontamento de Horas'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Apontamentos'),
            Tab(text: 'Funcionários'),
            Tab(text: 'Calendário'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildApontamentosTab(),
          _buildFuncionariosTab(),
          _buildCalendarioTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, RouteNames.apontamentoForm),
        icon: const Icon(Icons.add),
        label: const Text('Novo Apontamento'),
      ),
    );
  }

  Widget _buildApontamentosTab() => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 0,
        itemBuilder: (_, __) => const SizedBox.shrink(),
      );

  Widget _buildFuncionariosTab() => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 0,
        itemBuilder: (_, __) => const SizedBox.shrink(),
      );

  Widget _buildCalendarioTab() => const Center(
        child: Text('Calendário de Apontamentos'),
      );
}
