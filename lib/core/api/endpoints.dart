class Endpoints {
  Endpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String me = '/auth/me';

  // Pedidos
  static const String pedidos = '/pedidos';
  static const String pedidoDetalhe = '/pedidos/{id}';

  // Financeiro
  static const String contasReceber = '/financeiro/contas-receber';
  static const String contasPagar = '/financeiro/contas-pagar';

  // Programação
  static const String programacao = '/programacao';
  static const String semanas = '/programacao/semanas';
  static const String producao = '/programacao/producao';

  // Apontamento de Horas
  static const String apontamentos = '/apontamentos';
  static const String jornadas = '/apontamentos/jornadas';
  static const String funcionarios = '/funcionarios';

  // Relatórios
  static const String relatorios = '/relatorios';

  // Cadastros
  static const String clientes = '/cadastros/clientes';
  static const String fornecedores = '/cadastros/fornecedores';
  static const String produtos = '/cadastros/produtos';
  static const String tecidos = '/cadastros/tecidos';
  static const String transportadoras = '/cadastros/transportadoras';
  static const String formasPagamento = '/cadastros/formas-pagamento';

  // Configurações
  static const String configuracoes = '/configuracoes';
  static const String empresa = '/empresa';
  static const String filiais = '/empresa/filiais';
  static const String menus = '/menus';
}
