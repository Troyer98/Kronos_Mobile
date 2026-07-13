import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../routes/route_names.dart';
import '../../../../providers/pedidos_provider.dart';
import '../../../../core/models/pedido.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  DateTime _semanaAtual = KronosDateUtils.startOfWeek(DateTime.now());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PedidosProvider>().carregarDados();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pedidos'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Pedidos'),
              Tab(text: 'Programação'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPedidosTab(),
            _buildProgramacaoTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.pushNamed(context, RouteNames.pedidoForm),
          icon: const Icon(Icons.add),
          label: const Text('Novo'),
          backgroundColor: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildPedidosTab() {
    return Column(
      children: [
        _buildFiltrosBar(),
        Expanded(child: _buildPedidosList()),
      ],
    );
  }

  Widget _buildFiltrosBar() {
    return Consumer<PedidosProvider>(
      builder: (context, provider, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: SearchBar(
                  hintText: 'Número do pedido ou cliente',
                  leading: const Icon(Icons.search),
                  onChanged: (value) => provider.setPedidosSearch(value),
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    _buildStatusChip(context, 'todos', 'Todos'),
                    _buildStatusChip(context, 'A', 'Abertos'),
                    _buildStatusChip(context, 'P', 'Produção'),
                    _buildStatusChip(context, 'R', 'Pronto'),
                    _buildStatusChip(context, 'E', 'Entregue'),
                    _buildStatusChip(context, 'C', 'Cancelados'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildFilterDropdown(
                        label: 'Cliente',
                        value: provider.pedidosClienteFilter,
                        items: [
                          'todos',
                          ...provider.clientes.map((c) => c.id)
                        ],
                        labels: [
                          'Todos',
                          ...provider.clientes.map((c) => c.nome)
                        ],
                        onChanged: (v) => provider.setPedidosClienteFilter(v),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: provider.limparFiltros,
                          icon: const Icon(Icons.filter_alt_off_outlined),
                          label: const Text('Limpar filtros'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildDateRangeField(
                        context: context,
                        label: 'Data do pedido',
                        startDate: provider.pedidosDataPedidoInicio,
                        endDate: provider.pedidosDataPedidoFim,
                        onPickStart: provider.setPedidosDataPedidoInicio,
                        onPickEnd: provider.setPedidosDataPedidoFim,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildDateRangeField(
                        context: context,
                        label: 'Data de entrega',
                        startDate: provider.pedidosDataEntregaInicio,
                        endDate: provider.pedidosDataEntregaFim,
                        onPickStart: provider.setPedidosDataEntregaInicio,
                        onPickEnd: provider.setPedidosDataEntregaFim,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusChip(BuildContext context, String status, String label) {
    return Consumer<PedidosProvider>(
      builder: (context, provider, _) {
        final isSelected = provider.pedidosStatusFilter == status;
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: FilterChip(
            label: Text(label),
            selected: isSelected,
            onSelected: (_) => provider.setPedidosStatusFilter(status),
            selectedColor: AppColors.primary.withValues(alpha: 0.2),
            checkmarkColor: AppColors.primary,
          ),
        );
      },
    );
  }

  Widget _buildFilterDropdown({
    required String label,
    required String value,
    required List<String> items,
    required List<String> labels,
    required Function(String) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      items: List.generate(items.length, (i) {
        return DropdownMenuItem(value: items[i], child: Text(labels[i]));
      }),
      onChanged: (v) => v != null ? onChanged(v) : null,
    );
  }

  Widget _buildDateRangeField({
    required BuildContext context,
    required String label,
    required DateTime? startDate,
    required DateTime? endDate,
    required ValueChanged<DateTime?> onPickStart,
    required ValueChanged<DateTime?> onPickEnd,
  }) {
    final provider = context.read<PedidosProvider>();
    final startLabel = startDate != null ? provider.formatarData(startDate.toIso8601String()) : 'Início';
    final endLabel = endDate != null ? provider.formatarData(endDate.toIso8601String()) : 'Fim';

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.labelMedium),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final selected = await showDatePicker(
                        context: context,
                        initialDate: startDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (selected != null) {
                        onPickStart(selected);
                      }
                    },
                    child: Text(startLabel),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text('a'),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final selected = await showDatePicker(
                        context: context,
                        initialDate: endDate ?? startDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (selected != null) {
                        onPickEnd(selected);
                      }
                    },
                    child: Text(endLabel),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPedidosList() {
    return Consumer<PedidosProvider>(
      builder: (context, provider, _) {
        final filtered = provider.filteredPedidos;
        final resumo = provider.getResumoFinanceiro();

        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.errorMessage != null && provider.errorMessage!.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                provider.errorMessage!,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.red[700]),
              ),
            ),
          );
        }

        if (filtered.isEmpty) {
          return Center(
            child: Text(
              'Nenhum pedido encontrado',
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey[600]),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            // Resumo financeiro
            _buildResumoFinanceiro(resumo),
            const SizedBox(height: 12),
            // Lista de pedidos
            ...filtered.map((pedido) => _buildPedidoCard(context, pedido)),
          ],
        );
      },
    );
  }

  Widget _buildResumoFinanceiro(Map<String, double> resumo) {
    return Row(
      children: [
        Expanded(
          child: _buildResumoCard(
            'Total',
            context.read<PedidosProvider>().formatarDinheiro(resumo['todos'] ?? 0),
            Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildResumoCard(
            'Entregues',
            context.read<PedidosProvider>().formatarDinheiro(resumo['entregues'] ?? 0),
            Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildResumoCard(String label, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTextStyles.h3.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPedidoCard(BuildContext context, Pedido pedido) {
    final provider = context.read<PedidosProvider>();
    final statusColor = _getStatusColor(pedido.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Row(
          children: [
            Expanded(child: Text(pedido.codigo, style: AppTextStyles.labelLarge)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                pedido.getStatusLabel(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(pedido.nomeCliente ?? '-'),
            Text(provider.formatarData(pedido.dataPedido)),
            Text(provider.formatarDinheiro(pedido.vlTotalPedido)),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            if (provider.getStatusAnterior(pedido.status) != null)
              PopupMenuItem(
                child: const Text('← Voltar'),
                onTap: () {
                  final anterior = provider.getStatusAnterior(pedido.status);
                  if (anterior != null) {
                    provider.atualizarStatusPedido(pedido.id, anterior);
                  }
                },
              ),
            if (provider.getProximoStatus(pedido.status).isNotEmpty)
              PopupMenuItem(
                child: const Text('Próximo →'),
                onTap: () {
                  final proximo = provider.getProximoStatus(pedido.status);
                  if (proximo.isNotEmpty) {
                    provider.atualizarStatusPedido(pedido.id, proximo);
                  }
                },
              ),
            if (pedido.status == 'C')
              PopupMenuItem(
                child: const Text('Reativar'),
                onTap: () => provider.atualizarStatusPedido(pedido.id, 'A'),
              )
            else
              PopupMenuItem(
                child: const Text('Cancelar'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Cancelar Pedido'),
                      content: const Text('Tem certeza que deseja cancelar este pedido?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Não'),
                        ),
                        TextButton(
                          onPressed: () {
                            provider.cancelarPedido(pedido.id);
                            Navigator.pop(context);
                          },
                          child: const Text('Sim'),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
        onTap: () {
          Navigator.pushNamed(
            context,
            RouteNames.pedidoDetalhe,
            arguments: {'id': pedido.id},
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'A':
        return Colors.green;
      case 'P':
        return Colors.orange;
      case 'R':
        return Colors.amber;
      case 'E':
        return Colors.blue;
      case 'C':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildProgramacaoTab() {
    return Consumer<PedidosProvider>(
      builder: (context, provider, _) {
        final diasSemana = KronosDateUtils.daysOfWeek(_semanaAtual);
        final labelsDias = const {
          1: 'Segunda',
          2: 'Terça',
          3: 'Quarta',
          4: 'Quinta',
          5: 'Sexta',
          6: 'Sábado',
          7: 'Domingo',
        };

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              color: Theme.of(context).colorScheme.surface,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      setState(() => _semanaAtual = _semanaAtual.subtract(const Duration(days: 7)));
                      await provider.carregarProgramacaoSemanal(_semanaAtual);
                    },
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      KronosDateUtils.formatRange(diasSemana.first, diasSemana.last),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.labelLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      setState(() => _semanaAtual = _semanaAtual.add(const Duration(days: 7)));
                      await provider.carregarProgramacaoSemanal(_semanaAtual);
                    },
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
            if (provider.isLoadingProgramacao)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    final dia = index + 1;
                    final data = diasSemana[index];
                    final itensDia = provider.getProgramacaoDia(dia);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        title: Text(
                          '${labelsDias[dia]} - ${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}',
                          style: AppTextStyles.labelLarge,
                        ),
                        subtitle: Text('${itensDia.length} item(ns)'),
                        children: [
                          DragTarget<ProgramacaoItem>(
                            onWillAcceptWithDetails: (_) => true,
                            onAcceptWithDetails: (details) async {
                              final sucesso = await provider.moverItemProgramacao(details.data, dia);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    sucesso
                                        ? 'Item movido para ${labelsDias[dia]}'
                                        : provider.errorMessage ?? 'Não foi possível mover o item',
                                  ),
                                ),
                              );
                            },
                            builder: (context, _, __) {
                              if (itensDia.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.only(bottom: 12),
                                  child: ListTile(
                                    title: Text('Nenhum item programado'),
                                    subtitle: Text('Arraste um item de outro dia para cá'),
                                  ),
                                );
                              }

                              return Column(
                                children: itensDia
                                    .map((item) => _buildProgramacaoItemCard(context, item, labelsDias))
                                    .toList(),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildProgramacaoItemCard(
    BuildContext context,
    ProgramacaoItem item,
    Map<int, String> labelsDias,
  ) {
    return LongPressDraggable<ProgramacaoItem>(
      data: item,
      feedback: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary),
          ),
          child: Text(
            'Pedido ${item.numeroPedido} - ${item.nomeProduto ?? 'Produto'}',
            style: AppTextStyles.bodyMedium,
          ),
        ),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: ListTile(
          title: Text(
            'Pedido ${item.numeroPedido} - ${item.nomeProduto ?? '-'}',
            style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            '${item.nomeCliente ?? '-'} • ${item.nomeTecido ?? '-'} • Qtd ${item.quantidade}',
            style: AppTextStyles.bodySmall,
          ),
          trailing: PopupMenuButton<int>(
            tooltip: 'Mover para outro dia',
            onSelected: (novoDia) async {
              final provider = context.read<PedidosProvider>();
              final sucesso = await provider.moverItemProgramacao(item, novoDia);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    sucesso
                        ? 'Item movido para ${labelsDias[novoDia]}'
                        : provider.errorMessage ?? 'Não foi possível mover o item',
                  ),
                ),
              );
            },
            itemBuilder: (context) {
              return List.generate(
                7,
                (index) => PopupMenuItem<int>(
                  value: index + 1,
                  child: Text(labelsDias[index + 1] ?? ''),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
