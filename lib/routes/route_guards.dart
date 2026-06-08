import 'package:flutter/material.dart';
import '../core/services/auth_service.dart';
import 'route_names.dart';

class RouteGuards {
  RouteGuards._();

  /// Rotas que não requerem autenticação
  static const _publicRoutes = [
    RouteNames.splash,
    RouteNames.login,
  ];

  /// Verifica se a rota requer autenticação e redireciona se necessário.
  /// Retorna um Widget de redirecionamento ou null se a navegação é permitida.
  static Widget? check(String route) {
    if (_publicRoutes.contains(route)) return null;

    // Verificação síncrona — a checagem completa é feita no SplashPage
    return null;
  }

  /// Verifica se o usuário está autenticado de forma assíncrona
  static Future<bool> isAuthenticated() => AuthService.instance.isLoggedIn();

  /// Middleware para proteger rotas — use em onGenerateRoute
  static Future<Route<dynamic>?> guardRoute(
    RouteSettings settings,
    Route<dynamic> Function() buildRoute,
    Route<dynamic> Function() buildLoginRoute,
  ) async {
    final name = settings.name ?? '';
    if (_publicRoutes.contains(name)) return buildRoute();

    final isLoggedIn = await isAuthenticated();
    return isLoggedIn ? buildRoute() : buildLoginRoute();
  }
}
