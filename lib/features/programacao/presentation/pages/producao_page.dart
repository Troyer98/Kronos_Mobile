import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ProducaoPage extends StatefulWidget {
  const ProducaoPage({super.key});

  @override
  State<ProducaoPage> createState() => _ProducaoPageState();
}

class _ProducaoPageState extends State<ProducaoPage> {
  String _filtroSetor = 'todos';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produção'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          _buildResumoBar(),
          _buildSetorFilter(),
          Expanded(child: _buildProducaoList()),
        ],
      ),
    );
  }

  Widget _buildResumoBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.primary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildResumoItem('Em Produção', '12', Colors.orange),
          _buildResumoItem('Concluídos', '8', Colors.green),
          _buildResumoItem('Pendentes', '5', Colors.white),
        ],
      ),
    );
  }

  Widget _buildResumoItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }

  Widget _buildSetorFilter() {
    final setores = ['todos', 'corte', 'costura', 'acabamento', 'expedição'];
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        children: setores.map((s) {
          final isSelected = _filtroSetor == s;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(s[0].toUpperCase() + s.substring(1)),
              selected: isSelected,
              onSelected: (_) => setState(() => _filtroSetor = s),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProducaoList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 0,
      itemBuilder: (_, __) => const SizedBox.shrink(),
    );
  }
}
