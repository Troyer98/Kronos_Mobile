import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/models/pedido.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../providers/pedidos_provider.dart';

class PedidoFormPage extends StatefulWidget {
  final String? pedidoId;
  const PedidoFormPage({super.key, this.pedidoId});

  @override
  State<PedidoFormPage> createState() => _PedidoFormPageState();
}

class _PedidoFormPageState extends State<PedidoFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _observacaoController = TextEditingController();
  final _descontoPedidoController = TextEditingController(text: '0');
  final _acrescimoPedidoController = TextEditingController(text: '0');

  String? _clienteSelecionado;
  String? _metodoPagamento;
  DateTime _dataPedido = DateTime.now();
  DateTime? _dataEntrega;
  bool _isLoading = false;
  bool _isInicializando = true;
  final List<_ItemFormData> _itens = [];

  bool get isEdit => pedidoId != null;
  String? get pedidoId => widget.pedidoId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _carregarDadosIniciais());
  }

  @override
  void dispose() {
    _observacaoController.dispose();
    _descontoPedidoController.dispose();
    _acrescimoPedidoController.dispose();
    for (final item in _itens) {
      item.dispose();
    }
    super.dispose();
  }

  Future<void> _carregarDadosIniciais() async {
    final provider = context.read<PedidosProvider>();

    await provider.garantirCatalogosCarregados();

    if (isEdit && pedidoId != null) {
      final pedido = await provider.carregarPedidoDetalhe(pedidoId!);
      if (pedido != null) {
        _clienteSelecionado = pedido.idCliente;
        _metodoPagamento = pedido.metodoPagamento;
        _dataPedido = DateTime.tryParse(pedido.dataPedido) ?? DateTime.now();
        _dataEntrega = DateTime.tryParse(pedido.dataEntrega ?? '');
        _observacaoController.text = pedido.observacao ?? '';
        _descontoPedidoController.text = pedido.vlDesconto.toStringAsFixed(2);
        _acrescimoPedidoController.text = pedido.vlAcrescimo.toStringAsFixed(2);

        for (final i in pedido.itens ?? <PedidoItem>[]) {
          _itens.add(
            _ItemFormData.fromPedidoItem(
              item: i,
            ),
          );
        }
      }
    }

    if (_itens.isEmpty) {
      _adicionarItem();
    }

    if (mounted) {
      setState(() {
        _isInicializando = false;
      });
    }
  }

  void _adicionarItem() {
    setState(() {
      _itens.add(_ItemFormData());
    });
  }

  void _removerItem(int index) {
    if (_itens.length == 1) return;
    setState(() {
      _itens[index].dispose();
      _itens.removeAt(index);
    });
  }

  double _parseDoubleController(TextEditingController controller) {
    return double.tryParse(controller.text.replaceAll(',', '.')) ?? 0;
  }

  double _totalItens() {
    return _itens.fold(0, (sum, item) => sum + item.total);
  }

  double _totalPedido() {
    final totalItens = _totalItens();
    final desconto = _parseDoubleController(_descontoPedidoController);
    final acrescimo = _parseDoubleController(_acrescimoPedidoController);
    return totalItens - desconto + acrescimo;
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate() || _clienteSelecionado == null) {
      return;
    }

    final provider = context.read<PedidosProvider>();

    if (_itens.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Adicione ao menos um item no pedido.')),
      );
      return;
    }

    for (final item in _itens) {
      if (item.produtoId == null || item.tecidoId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Selecione produto e tecido para todos os itens.')),
        );
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      final itensPedido = _itens
          .map(
            (i) => PedidoItem(
              id: i.id ?? '',
              idPedido: pedidoId ?? '',
              idProduto: i.produtoId!,
              idTecido: i.tecidoId,
              quantidade: i.quantidade,
              vlItem: i.valorUnitario,
              vlDesconto: i.desconto,
              vlAcrescimo: i.acrescimo,
              vlTotal: i.total,
            ),
          )
          .toList();

      final pedido = Pedido(
        id: pedidoId ?? '',
        codigo: '',
        idCliente: _clienteSelecionado!,
        dataCadastro: DateTime.now().toIso8601String(),
        dataPedido: _dataPedido.toIso8601String(),
        dataEntrega: _dataEntrega?.toIso8601String(),
        vlTotalItens: _totalItens(),
        vlDesconto: _parseDoubleController(_descontoPedidoController),
        vlAcrescimo: _parseDoubleController(_acrescimoPedidoController),
        vlTotalPedido: _totalPedido(),
        metodoPagamento: _metodoPagamento,
        observacao: _observacaoController.text.trim().isEmpty
            ? null
            : _observacaoController.text.trim(),
        status: 'A',
        qtdItens: itensPedido.length,
      );

      if (isEdit && pedidoId != null) {
        await provider.atualizarPedido(pedidoId!, pedido, itensPedido);
      } else {
        await provider.criarPedido(pedido, itensPedido);
      }

      if (provider.errorMessage != null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(provider.errorMessage!)),
        );
        return;
      }

      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PedidosProvider>();

    if (_isInicializando || provider.isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(isEdit ? 'Editar Pedido' : 'Novo Pedido')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Editar Pedido' : 'Novo Pedido')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Dados do Pedido', style: AppTextStyles.h4),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _clienteSelecionado,
              decoration: const InputDecoration(
                labelText: 'Cliente *',
                prefixIcon: Icon(Icons.person_outline),
              ),
              items: provider.clientes
                  .map((cliente) => DropdownMenuItem<String>(
                        value: cliente.id,
                        child: Text(cliente.nome),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _clienteSelecionado = value),
              validator: (value) => value == null ? 'Selecione um cliente' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Data do Pedido *'),
              subtitle: Text(
                '${_dataPedido.day.toString().padLeft(2, '0')}/${_dataPedido.month.toString().padLeft(2, '0')}/${_dataPedido.year}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _dataPedido,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _dataPedido = picked);
              },
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Data de Entrega'),
              subtitle: Text(
                _dataEntrega != null
                    ? '${_dataEntrega!.day}/${_dataEntrega!.month}/${_dataEntrega!.year}'
                    : 'Não definida',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 7)),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _dataEntrega = picked);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _metodoPagamento,
              decoration: const InputDecoration(
                labelText: 'Forma de pagamento',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              items: provider.metodosPagamento
                  .map((metodo) => DropdownMenuItem<String>(
                        value: metodo,
                        child: Text(metodo),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _metodoPagamento = value),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _observacaoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Observações',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            Text('Itens do Pedido', style: AppTextStyles.h4),
            const SizedBox(height: 8),
            ...List.generate(_itens.length, (index) {
              final item = _itens[index];
              return _buildItemCard(provider, item, index);
            }),
            OutlinedButton.icon(
              onPressed: _adicionarItem,
              icon: const Icon(Icons.add),
              label: const Text('Adicionar Item'),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _descontoPedidoController,
                    decoration: const InputDecoration(labelText: 'Desconto do pedido'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _acrescimoPedidoController,
                    decoration: const InputDecoration(labelText: 'Acréscimo do pedido'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Resumo', style: AppTextStyles.labelLarge),
                    const SizedBox(height: 8),
                    Text('Total itens: ${provider.formatarDinheiro(_totalItens())}'),
                    Text('Total pedido: ${provider.formatarDinheiro(_totalPedido())}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _handleSave,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Text(isEdit ? 'Salvar Alterações' : 'Criar Pedido'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemCard(PedidosProvider provider, _ItemFormData item, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Text('Item ${index + 1}', style: AppTextStyles.labelLarge),
                const Spacer(),
                IconButton(
                  onPressed: () => _removerItem(index),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            DropdownButtonFormField<String>(
              value: item.produtoId,
              decoration: const InputDecoration(labelText: 'Produto *'),
              items: provider.produtos
                  .map((produto) => DropdownMenuItem<String>(
                        value: produto.id.toString(),
                        child: Text(produto.dsProduto),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => item.produtoId = value),
              validator: (value) => value == null ? 'Selecione um produto' : null,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: item.tecidoId,
              decoration: const InputDecoration(labelText: 'Tecido *'),
              items: provider.tecidos
                  .map((tecido) => DropdownMenuItem<String>(
                        value: tecido.id.toString(),
                        child: Text(tecido.fullLabel),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => item.tecidoId = value),
              validator: (value) => value == null ? 'Selecione um tecido' : null,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: item.quantidadeController,
                    decoration: const InputDecoration(labelText: 'Quantidade *'),
                    validator: Validators.required,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: item.valorController,
                    decoration: const InputDecoration(labelText: 'Valor unitário *'),
                    validator: Validators.required,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: item.descontoController,
                    decoration: const InputDecoration(labelText: 'Desconto'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: item.acrescimoController,
                    decoration: const InputDecoration(labelText: 'Acréscimo'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Total do item: ${provider.formatarDinheiro(item.total)}',
                style: AppTextStyles.labelLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemFormData {
  String? id;
  String? produtoId;
  String? tecidoId;

  final TextEditingController quantidadeController;
  final TextEditingController valorController;
  final TextEditingController descontoController;
  final TextEditingController acrescimoController;

  _ItemFormData({
    this.id,
    this.produtoId,
    this.tecidoId,
    TextEditingController? quantidadeController,
    TextEditingController? valorController,
    TextEditingController? descontoController,
    TextEditingController? acrescimoController,
  })  : quantidadeController = quantidadeController ?? TextEditingController(text: '1'),
        valorController = valorController ?? TextEditingController(text: '0'),
        descontoController = descontoController ?? TextEditingController(text: '0'),
        acrescimoController = acrescimoController ?? TextEditingController(text: '0');

  factory _ItemFormData.fromPedidoItem({
    required PedidoItem item,
  }) {
    return _ItemFormData(
      id: item.id,
      produtoId: item.idProduto,
      tecidoId: item.idTecido,
      quantidadeController: TextEditingController(text: item.quantidade.toString()),
      valorController: TextEditingController(text: item.vlItem.toStringAsFixed(2)),
      descontoController: TextEditingController(text: item.vlDesconto.toStringAsFixed(2)),
      acrescimoController: TextEditingController(text: item.vlAcrescimo.toStringAsFixed(2)),
    );
  }

  int get quantidade => int.tryParse(quantidadeController.text) ?? 0;

  double _doubleValue(TextEditingController controller) {
    return double.tryParse(controller.text.replaceAll(',', '.')) ?? 0;
  }

  double get valorUnitario => _doubleValue(valorController);
  double get desconto => _doubleValue(descontoController);
  double get acrescimo => _doubleValue(acrescimoController);
  double get total => (quantidade * valorUnitario) - desconto + acrescimo;

  void dispose() {
    quantidadeController.dispose();
    valorController.dispose();
    descontoController.dispose();
    acrescimoController.dispose();
  }
}
