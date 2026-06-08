class RouteNames {
  RouteNames._();

  // Auth
  static const String splash = '/';
  static const String login = '/login';

  // Home
  static const String home = '/home';

  // Pedidos
  static const String pedidos = '/pedidos';
  static const String pedidoDetalhe = '/pedidos/:id';
  static const String pedidoForm = '/pedidos/form';
  static const String pedidoFiltro = '/pedidos/filtro';

  // Financeiro
  static const String financeiro = '/financeiro';
  static const String contasReceber = '/financeiro/contas-receber';
  static const String contasPagar = '/financeiro/contas-pagar';

  // Programação
  static const String programacao = '/programacao';
  static const String semana = '/programacao/semana';
  static const String producao = '/programacao/producao';

  // Apontamento de Horas
  static const String apontamentoHoras = '/apontamento-horas';
  static const String apontamentoForm = '/apontamento-horas/form';
  static const String funcionarioHoras = '/apontamento-horas/funcionario/:id';
  static const String produtividade = '/apontamento-horas/produtividade';
  static const String calendarioHoras = '/apontamento-horas/calendario';

  // Relatórios
  static const String relatorios = '/relatorios';

  // Cadastros
  static const String cadastros = '/cadastros';
  static const String clientes = '/cadastros/clientes';
  static const String fornecedores = '/cadastros/fornecedores';
  static const String funcionarios = '/cadastros/funcionarios';
  static const String produtos = '/cadastros/produtos';

  // Configurações
  static const String configuracoes = '/configuracoes';
}
