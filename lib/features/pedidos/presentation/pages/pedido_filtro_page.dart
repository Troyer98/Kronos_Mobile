import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';

class PedidoFiltroPage extends StatefulWidget {
  const PedidoFiltroPage({super.key});

  @override
  State<PedidoFiltroPage> createState() => _PedidoFiltroPageState();
}

class _PedidoFiltroPageState extends State<PedidoFiltroPage> {
  String? _status;
  DateTime? _dataInicio;
  DateTime? _dataFim;
  String? _clienteId;

  void _aplicarFiltros() => Navigator.pop(context, {
        'status': _status,
        'dataInicio': _dataInicio?.toIso8601String(),
        'dataFim': _dataFim?.toIso8601String(),
        'clienteId': _clienteId,
      });

  void _limparFiltros() {
    setState(() {
      _status = null;
      _dataInicio = null;
      _dataFim = null;
      _clienteId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filtrar Pedidos'),
        actions: [
          TextButton(
            onPressed: _limparFiltros,
            child: const Text('Limpar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Status', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              'Aberto', 'Em Produção', 'Pronto', 'Entregue', 'Cancelado',
            ].map((s) {
              final value = s.toLowerCase().replaceAll(' ', '_');
              return FilterChip(
                label: Text(s),
                selected: _status == value,
                onSelected: (_) => setState(() => _status = _status == value ? null : value),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text('Período', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_today, size: 16),
                  label: Text(_dataInicio != null
                      ? '${_dataInicio!.day}/${_dataInicio!.month}/${_dataInicio!.year}'
                      : 'Data inicial'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _dataInicio ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => _dataInicio = picked);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_today, size: 16),
                  label: Text(_dataFim != null
                      ? '${_dataFim!.day}/${_dataFim!.month}/${_dataFim!.year}'
                      : 'Data final'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _dataFim ?? DateTime.now(),
                      firstDate: _dataInicio ?? DateTime(2020),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) setState(() => _dataFim = picked);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: _aplicarFiltros,
          child: const Text('Aplicar Filtros'),
        ),
      ),
    );
  }
}
