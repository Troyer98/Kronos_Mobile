import 'package:flutter/material.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../routes/route_names.dart';

class ApontamentosPage extends StatelessWidget {
  const ApontamentosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Apontamento de Horas',
      subtitle: 'Registro de Horas Trabalhadas',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: const Text('Apontamentos'),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                title: const Text('Produtividade'),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                title: const Text('Calendário'),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.apontamentoForm),
              icon: const Icon(Icons.add),
              label: const Text('Novo Apontamento'),
            ),
          ],
        ),
      ),
    );
  }
}
