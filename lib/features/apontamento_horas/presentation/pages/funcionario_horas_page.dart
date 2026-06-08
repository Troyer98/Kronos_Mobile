import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';

class FuncionarioHorasPage extends StatelessWidget {
  final String funcionarioId;
  const FuncionarioHorasPage({super.key, required this.funcionarioId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Horas do Funcionário')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildResumoCard(context),
          const SizedBox(height: 16),
          Text('Apontamentos', style: AppTextStyles.h4),
          const SizedBox(height: 8),
          const Center(child: Text('Nenhum apontamento encontrado')),
        ],
      ),
    );
  }

  Widget _buildResumoCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Resumo do Mês', style: AppTextStyles.h4),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildItem('Trabalhadas', '168h', Colors.green),
                _buildItem('Previstas', '176h', Colors.blue),
                _buildItem('Extras', '0h', Colors.orange),
                _buildItem('Faltas', '8h', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
