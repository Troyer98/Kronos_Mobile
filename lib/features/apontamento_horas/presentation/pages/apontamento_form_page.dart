import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';

class ApontamentoFormPage extends StatefulWidget {
  final String? apontamentoId;
  const ApontamentoFormPage({super.key, this.apontamentoId});

  @override
  State<ApontamentoFormPage> createState() => _ApontamentoFormPageState();
}

class _ApontamentoFormPageState extends State<ApontamentoFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _atividadeController = TextEditingController();
  final _observacaoController = TextEditingController();
  DateTime _dataInicio = DateTime.now();
  DateTime? _dataFim;
  String? _setorSelecionado;
  bool _isLoading = false;

  bool get isEdit => widget.apontamentoId != null;

  final List<String> _setores = ['Corte', 'Costura', 'Acabamento', 'Expedição', 'Administrativo'];

  @override
  void dispose() {
    _atividadeController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      // TODO: save via provider
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Apontamento' : 'Novo Apontamento'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              value: _setorSelecionado,
              decoration: const InputDecoration(
                labelText: 'Setor *',
                prefixIcon: Icon(Icons.work_outline),
              ),
              items: _setores.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v) => setState(() => _setorSelecionado = v),
              validator: (v) => v == null ? 'Selecione um setor' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _atividadeController,
              decoration: const InputDecoration(
                labelText: 'Atividade *',
                prefixIcon: Icon(Icons.task_alt_outlined),
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 16),
            Text('Período', style: AppTextStyles.labelLarge),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.access_time, size: 16),
                    label: Text(
                      '${_dataInicio.hour.toString().padLeft(2, '0')}:${_dataInicio.minute.toString().padLeft(2, '0')}',
                    ),
                    onPressed: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(_dataInicio),
                      );
                      if (time != null) {
                        setState(() => _dataInicio = DateTime(
                              _dataInicio.year,
                              _dataInicio.month,
                              _dataInicio.day,
                              time.hour,
                              time.minute,
                            ));
                      }
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('até'),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.access_time, size: 16),
                    label: Text(_dataFim != null
                        ? '${_dataFim!.hour.toString().padLeft(2, '0')}:${_dataFim!.minute.toString().padLeft(2, '0')}'
                        : 'Fim'),
                    onPressed: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) {
                        setState(() => _dataFim = DateTime(
                              _dataInicio.year,
                              _dataInicio.month,
                              _dataInicio.day,
                              time.hour,
                              time.minute,
                            ));
                      }
                    },
                  ),
                ),
              ],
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
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _handleSave,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Text(isEdit ? 'Salvar' : 'Registrar Apontamento'),
            ),
          ],
        ),
      ),
    );
  }
}
