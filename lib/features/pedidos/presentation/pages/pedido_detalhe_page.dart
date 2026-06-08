import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/helpers.dart';

class PedidoDetalhePage extends StatefulWidget {
  final String pedidoId;
  const PedidoDetalhePage({super.key, required this.pedidoId});

  @override
  State<PedidoDetalhePage> createState() => _PedidoDetalhePageState();
}

class _PedidoDetalhePageState extends State<PedidoDetalhePage>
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
        title: Text('Pedido #${widget.pedidoId}'),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'cancelar') {
                final confirmed = await Helpers.showConfirmDialog(
                  context,
                  title: 'Cancelar Pedido',
                  message: 'Deseja realmente cancelar este pedido?',
                  confirmText: 'Cancelar Pedido',
                );
                if (confirmed == true && mounted) {
                  // handle cancellation
                }
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'imprimir', child: Text('Imprimir')),
              const PopupMenuItem(value: 'cancelar', child: Text('Cancelar Pedido')),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Informações'),
            Tab(text: 'Itens'),
            Tab(text: 'Histórico'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildInfoTab(),
          _buildItensTab(),
          _buildHistoricoTab(),
        ],
      ),
      bottomNavigationBar: _buildStatusBar(),
    );
  }

  Widget _buildInfoTab() => const Center(child: Text('Informações do Pedido'));
  Widget _buildItensTab() => const Center(child: Text('Itens do Pedido'));
  Widget _buildHistoricoTab() => const Center(child: Text('Histórico'));

  Widget _buildStatusBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, -2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.pedidoEmProducao.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.pedidoEmProducao),
            ),
            child: Text(
              'Em Produção',
              style: TextStyle(
                color: AppColors.pedidoEmProducao,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 40)),
            child: const Text('Atualizar Status'),
          ),
        ],
      ),
    );
  }
}
