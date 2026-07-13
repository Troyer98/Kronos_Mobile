import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Sistema de cores principal - Nova Paleta Kronos
  static const Color background = Color(0xFFDEDEDE); // Fundo cinza claro
  static const Color foreground = Color(0xFF000000); // Texto preto
  static const Color card = Color(0xFFFAFAFA); // Cartões em branco suave
  static const Color cardForeground = Color(0xFF000000);
  static const Color popover = Color(0xFFFAFAFA);
  static const Color popoverForeground = Color(0xFF000000);
  static const Color primary = Color(0xFFF2C746); // Principal: Amarelo/Dourado
  static const Color primaryForeground = Color(0xFF000000);
  static const Color secondary = Color(0xFFFEE9B3); // Amarelo mais claro
  static const Color secondaryForeground = Color(0xFF000000);
  static const Color muted = Color(0xFFE8E8E8); // Cinza
  static const Color mutedForeground = Color(0xFF4A4A4A);
  static const Color accent = Color(0xFFD9A566); // Bege/Dourado para acentos
  static const Color accentForeground = Color(0xFF000000);
  static const Color destructive = Color(0xFFD4183D);
  static const Color destructiveForeground = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFD9A566); // Bordas em dourado claro
  static const Color input = Color(0xFF000000);
  static const Color inputBackground = Color(0xFFFFFBEE); // Fundo de input em amarelo muito claro
  static const Color switchBackground = Color(0xFFCBCED4);
  static const Color ring = Color(0xFFF2C746); // Ring em amarelo principal

  // Cores de gráfico - derivadas da paleta
  static const Color chart1 = Color(0xFF7A5D3A); // Marrom do menu
  static const Color chart2 = Color(0xFFF2C746); // Amarelo principal
  static const Color chart3 = Color(0xFFD9A566); // Bege/dourado
  static const Color chart4 = Color(0xFFEBA500); // Dourado mais vibrante
  static const Color chart5 = Color(0xFF5A4A3A); // Marrom mais escuro

  // Sidebar - adaptado à nova paleta
  static const Color sidebar = Color(0xFFE8E8E8); // Cinza claro
  static const Color sidebarForeground = Color(0xFF000000);
  static const Color sidebarPrimary = Color(0xFFF2C746); // Amarelo para destaques
  static const Color sidebarPrimaryForeground = Color(0xFF000000);
  static const Color sidebarAccent = Color(0xFFFEE9B3); // Amarelo mais claro
  static const Color sidebarAccentForeground = Color(0xFF000000);
  static const Color sidebarBorder = Color(0xFFD9A566); // Bege
  static const Color sidebarRing = Color(0xFFF2C746);

  // Cores legadas para compatibilidade
  static const Color backgroundLight = Color(0xFFDEDEDE);
  static const Color surfaceLight = Color(0xFFFAFAFA);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF4A4A4A);
  static const Color divider = Color(0xFFD9A566);

  // Feedback
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFB8C00);
  static const Color error = Color(0xFFD4183D);
  static const Color info = Color(0xFF1E88E5);

  // Neutros - Adaptados (sem painel escuro)
  static const Color backgroundDark = Color(0xFFC0C0C0); // Cinza mais escuro mantendo claridade
  static const Color surfaceDark = Color(0xFFD9D9D9); // Cinza claro
  static const Color textPrimaryDark = Color(0xFF000000);
  static const Color textSecondaryDark = Color(0xFF4A4A4A);

  // Status de Pedidos - com cores contrastantes
  static const Color pedidoAberto = Color(0xFF7A5D3A); // Marrom: Aguardando
  static const Color pedidoEmProducao = Color(0xFFFB8C00); // Laranja: Em andamento
  static const Color pedidoPronto = Color(0xFFF2C746); // Amarelo: Pronto
  static const Color pedidoEntregue = Color(0xFF43A047); // Verde: Concluído
  static const Color pedidoCancelado = Color(0xFFD4183D); // Vermelho: Cancelado

  // Financeiro
  static const Color receita = Color(0xFF43A047); // Verde
  static const Color despesa = Color(0xFFD4183D); // Vermelho
  static const Color pendente = Color(0xFFFB8C00); // Laranja
  static const Color vencido = Color(0xFFC62828); // Vermelho escuro
  static const Color pago = Color(0xFF2E7D32); // Verde escuro
}
