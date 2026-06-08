import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';

class PedidoFormPage extends StatefulWidget {
  final String? pedidoId;
  const PedidoFormPage({super.key, this.pedidoId});

  @override
  State<PedidoFormPage> createState() => _PedidoFormPageState();
}

class _PedidoFormPageState extends State<PedidoFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _clienteController = TextEditingController();
  final _observacaoController = TextEditingController();
  DateTime? _dataEntrega;
  bool _isLoading = false;

  bool get isEdit => pedidoId != null;
  String? get pedidoId => widget.pedidoId;

  @override
  void dispose() {
    _clienteController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      // TODO: save pedido via provider
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Editar Pedido' : 'Novo Pedido')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Dados do Pedido', style: AppTextStyles.h4),
            const SizedBox(height: 16),
            TextFormField(
              controller: _clienteController,
              decoration: const InputDecoration(
                labelText: 'Cliente *',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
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
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) setState(() => _dataEntrega = picked);
              },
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
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Adicionar Item'),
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
}
