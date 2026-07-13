import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../routes/route_names.dart';

class AppShell extends StatefulWidget {
  final Widget child;
  final String? title;
  final String? subtitle;
  final List<Widget>? appBarActions;

  const AppShell({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.appBarActions,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final usuario = authProvider.usuario;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title ?? 'Olá, ${usuario?.nome.split(' ').first ?? 'Usuário'}!',
              style: AppTextStyles.appBarTitle,
            ),
            if (widget.subtitle != null)
              Text(
                widget.subtitle!,
                style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
              ),
          ],
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        actions: [
          ...(widget.appBarActions ?? []),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PopupMenuButton<String>(
              onSelected: (String value) {
                if (value == 'profile') {
                  Navigator.pushNamed(context, RouteNames.configuracoes);
                } else if (value == 'logout') {
                  _showLogoutDialog(context, authProvider);
                }
              },
              itemBuilder: (BuildContext context) => [
                const PopupMenuItem<String>(
                  value: 'profile',
                  child: Row(
                    children: [
                      Icon(Icons.person_outline, size: 20),
                      SizedBox(width: 12),
                      Text('Meu Perfil'),
                    ],
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.exit_to_app, size: 20),
                      SizedBox(width: 12),
                      Text('Sair'),
                    ],
                  ),
                ),
              ],
              child: CircleAvatar(
                backgroundColor: Colors.white24,
                child: Icon(
                  Icons.account_circle,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColors.border,
              width: 1,
            ),
          ),
        ),
        child: NavigationBar(
          backgroundColor: Color(0xFF7A5D3A),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              label: 'Pedidos',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'Financeiro',
            ),
            NavigationDestination(
              icon: Icon(Icons.schedule_outlined),
              label: 'Horas',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_outlined),
              label: 'Menu',
            ),
          ],
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int index) {
            setState(() => _selectedIndex = index);
            _handleNavigation(index, context);
          },
        ),
      ),
    );
  }

  void _handleNavigation(int index, BuildContext context) {
    switch (index) {
      case 0:
        // Dashboard
        if (ModalRoute.of(context)?.settings.name != RouteNames.home) {
          Navigator.pushNamed(context, RouteNames.home);
        }
        break;
      case 1:
        // Pedidos
        Navigator.pushNamed(context, RouteNames.pedidos);
        break;
      case 2:
        // Financeiro
        Navigator.pushNamed(context, RouteNames.financeiro);
        break;
      case 3:
        // Apontamento Horas
        Navigator.pushNamed(context, RouteNames.apontamentoHoras);
        break;
      case 4:
        // Programação
        Navigator.pushNamed(context, RouteNames.programacao);
        break;
    }
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Deslogar'),
        content: const Text('Tem certeza que deseja sair?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              authProvider.logout();
              Navigator.of(context).pop();
              Navigator.pushNamedAndRemoveUntil(
                context,
                RouteNames.login,
                (route) => false,
              );
            },
            child: const Text(
              'Sair',
              style: TextStyle(color: AppColors.destructive),
            ),
          ),
        ],
      ),
    );
  }
}
