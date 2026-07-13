import 'package:flutter/material.dart';
import '../features/auth/presentation/pages/splash_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/pedidos/presentation/pages/pedidos_page.dart';
import '../features/pedidos/presentation/pages/pedido_detalhe_page.dart';
import '../features/pedidos/presentation/pages/pedido_form_page.dart';
import '../features/pedidos/presentation/pages/pedido_filtro_page.dart';
import '../features/financeiro/presentation/pages/financeiro_page.dart';
import '../features/programacao/presentation/pages/programacao_page.dart';
import '../features/programacao/presentation/pages/semana_page.dart';
import '../features/programacao/presentation/pages/producao_page.dart';
import '../features/apontamento_horas/presentation/pages/apontamentos_page.dart';
import '../features/apontamento_horas/presentation/pages/apontamento_form_page.dart';
import '../features/apontamento_horas/presentation/pages/funcionario_horas_page.dart';
import '../features/apontamento_horas/presentation/pages/produtividade_page.dart';
import '../features/apontamento_horas/presentation/pages/calendario_horas_page.dart';
import 'route_names.dart';
import 'route_guards.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    // Extract route name and arguments
    final name = settings.name ?? '';
    final args = settings.arguments as Map<String, dynamic>?;

    // Apply guards
    final guardResult = RouteGuards.check(name);
    if (guardResult != null) {
      return MaterialPageRoute(
        builder: (_) => guardResult,
        settings: settings,
      );
    }

    switch (name) {
      case RouteNames.splash:
        return _buildRoute(const SplashPage(), settings);
      case RouteNames.login:
        return _buildRoute(const LoginPage(), settings);
      case RouteNames.home:
        return _buildRoute(const HomePage(), settings);
      case RouteNames.pedidos:
        return _buildRoute(const PedidosPage(), settings);
      case RouteNames.pedidoDetalhe:
        final dynamic rawArgs = settings.arguments;
        String id = '';
        if (rawArgs is Map<String, dynamic>) {
          id = rawArgs['id']?.toString() ?? '';
        } else if (rawArgs is String) {
          id = rawArgs;
        }
        return _buildRoute(PedidoDetalhePage(pedidoId: id), settings);
      case RouteNames.pedidoForm:
        return _buildRoute(PedidoFormPage(pedidoId: args?['id'] as String?), settings);
      case RouteNames.pedidoFiltro:
        return _buildRoute(const PedidoFiltroPage(), settings);
      case RouteNames.financeiro:
        return _buildRoute(const FinanceiroPage(), settings);
      case RouteNames.programacao:
        return _buildRoute(const ProgramacaoPage(), settings);
      case RouteNames.semana:
        return _buildRoute(const SemanaPage(), settings);
      case RouteNames.producao:
        return _buildRoute(const ProducaoPage(), settings);
      case RouteNames.apontamentoHoras:
        return _buildRoute(const ApontamentosPage(), settings);
      case RouteNames.apontamentoForm:
        return _buildRoute(
            ApontamentoFormPage(apontamentoId: args?['id'] as String?), settings);
      case RouteNames.funcionarioHoras:
        final id = args?['id'] as String? ?? '';
        return _buildRoute(FuncionarioHorasPage(funcionarioId: id), settings);
      case RouteNames.produtividade:
        return _buildRoute(const ProdutividadePage(), settings);
      case RouteNames.calendarioHoras:
        return _buildRoute(const CalendarioHorasPage(), settings);
      default:
        return _buildRoute(
          Scaffold(
            appBar: AppBar(title: const Text('Página não encontrada')),
            body: Center(child: Text('Rota "$name" não encontrada')),
          ),
          settings,
        );
    }
  }

  static MaterialPageRoute _buildRoute(Widget page, RouteSettings settings) {
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
