import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../providers/pedidos_provider.dart';
import '../../../../routes/route_names.dart';
import '../../../../core/models/pedido.dart';

class PedidoDetalhePage extends StatefulWidget {
  final String pedidoId;
  const PedidoDetalhePage({super.key, required this.pedidoId});

  @override
  State<PedidoDetalhePage> createState() => _PedidoDetalhePageState();
}

class _PedidoDetalhePageState extends State<PedidoDetalhePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Pedido? _pedido;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _carregarPedido());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _carregarPedido() async {
    setState(() => _isLoading = true);
    final provider = context.read<PedidosProvider>();
    final pedido = await provider.carregarPedidoDetalhe(widget.pedidoId);
    if (!mounted) return;
    setState(() {
      _pedido = pedido;
      _isLoading = false;
    });
  }

  Future<void> _atualizarStatus(PedidosProvider provider, String novoStatus) async {
    final pedido = _pedido;
    if (pedido == null) return;

    await provider.atualizarStatusPedido(pedido.id, novoStatus);
    if (!mounted) return;
    await _carregarPedido();
  }

  String _statusLabel(String status) {
    const labels = {
      'A': 'Aberto',
      'P': 'Produção',
      'R': 'Pronto',
      'E': 'Entregue',
      'C': 'Cancelado',
    };
    return labels[status] ?? status;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<PedidosProvider>();

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Pedido #${widget.pedidoId}')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final pedido = _pedido;
    if (pedido == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Pedido #${widget.pedidoId}')),
        body: const Center(child: Text('Pedido não encontrado.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Pedido #${pedido.codigo.isEmpty ? pedido.id : pedido.codigo}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () async {
              await Navigator.pushNamed(
                context,
                RouteNames.pedidoForm,
                arguments: {'id': pedido.id},
              );
              if (!context.mounted) return;
              await _carregarPedido();
            },
          ),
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
                  await provider.cancelarPedido(pedido.id);
                  await _carregarPedido();
                }
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'cancelar', child: Text('Cancelar Pedido')),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Informações'),
            Tab(text: 'Itens'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildInfoTab(provider, pedido),
          _buildItensTab(provider, pedido),
        ],
      ),
      bottomNavigationBar: _buildStatusBar(provider, pedido),
    );
  }

  Widget _buildInfoTab(PedidosProvider provider, Pedido pedido) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoCard('Cliente', pedido.nomeCliente ?? '-'),
        _buildInfoCard('Status', pedido.getStatusLabel()),
        _buildInfoCard('Data do pedido', provider.formatarData(pedido.dataPedido)),
        _buildInfoCard('Data de entrega', provider.formatarData(pedido.dataEntrega)),
        _buildInfoCard('Forma de pagamento', pedido.metodoPagamento ?? '-'),
        _buildInfoCard('Observação', (pedido.observacao?.isNotEmpty ?? false) ? pedido.observacao! : '-'),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resumo Financeiro', style: AppTextStyles.labelLarge),
                const SizedBox(height: 8),
                Text('Total itens: ${provider.formatarDinheiro(pedido.vlTotalItens)}'),
                Text('Desconto: ${provider.formatarDinheiro(pedido.vlDesconto)}'),
                Text('Acréscimo: ${provider.formatarDinheiro(pedido.vlAcrescimo)}'),
                Text(
                  'Total do pedido: ${provider.formatarDinheiro(pedido.vlTotalPedido)}',
                  style: AppTextStyles.labelLarge,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title, style: AppTextStyles.labelMedium),
        subtitle: Text(value, style: AppTextStyles.bodyMedium),
      ),
    );
  }

  Widget _buildItensTab(PedidosProvider provider, Pedido pedido) {
    final itens = pedido.itens ?? [];
    if (itens.isEmpty) {
      return const Center(child: Text('Nenhum item encontrado para este pedido.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: itens.length,
      itemBuilder: (context, index) {
        final item = itens[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(item.dsProduto ?? 'Produto ${item.idProduto}'),
            subtitle: Text('Qtd ${item.quantidade} • Unitário ${provider.formatarDinheiro(item.vlItem)}'),
            trailing: Text(
              provider.formatarDinheiro(item.vlTotal),
              style: AppTextStyles.labelLarge,
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusBar(PedidosProvider provider, Pedido pedido) {
    final proximoStatus = provider.getProximoStatus(pedido.status);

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
              pedido.getStatusLabel(),
              style: TextStyle(
                color: AppColors.pedidoEmProducao,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: proximoStatus.isEmpty
                ? null
                : () => _atualizarStatus(provider, proximoStatus),
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 40)),
            child: Text(
              proximoStatus.isEmpty
                  ? 'Sem avanço'
                  : 'Ir para ${_statusLabel(proximoStatus)}',
            ),
          ),
        ],
      ),
    );
  }
}
