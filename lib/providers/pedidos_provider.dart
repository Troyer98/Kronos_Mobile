import 'package:flutter/foundation.dart';
import '../core/models/pedido.dart';
import '../core/models/catalogo.dart';
import '../core/api/api_client.dart';
import '../core/api/endpoints.dart';
import '../core/utils/date_utils.dart';

class PedidosProvider extends ChangeNotifier {
  List<Pedido> _pedidos = [];
  List<Cliente> _clientes = [];
  List<Produto> _produtos = [];
  List<Tecido> _tecidos = [];
  List<Categoria> _categorias = [];
  List<ProgramacaoItem> _programacao = [];

  bool _isLoading = false;
  bool _isLoadingProgramacao = false;
  String? _errorMessage;

  // Filtros da consulta de pedidos
  String _pedidosSearch = '';
  String _pedidosClienteFilter = 'todos';
  String _pedidosStatusFilter = 'todos';
  DateTime? _pedidosDataPedidoInicio;
  DateTime? _pedidosDataPedidoFim;
  DateTime? _pedidosDataEntregaInicio;
  DateTime? _pedidosDataEntregaFim;

  DateTime _semanaProgramacao = KronosDateUtils.startOfWeek(DateTime.now());

  // Getters
  List<Pedido> get pedidos => _pedidos;
  List<Cliente> get clientes => _clientes;
  List<Produto> get produtos => _produtos;
  List<Tecido> get tecidos => _tecidos;
  List<Categoria> get categorias => _categorias;
  List<ProgramacaoItem> get programacao => _programacao;
  bool get isLoading => _isLoading;
  bool get isLoadingProgramacao => _isLoadingProgramacao;
  String? get errorMessage => _errorMessage;

  String get pedidosSearch => _pedidosSearch;
  String get pedidosClienteFilter => _pedidosClienteFilter;
  String get pedidosStatusFilter => _pedidosStatusFilter;
  DateTime? get pedidosDataPedidoInicio => _pedidosDataPedidoInicio;
  DateTime? get pedidosDataPedidoFim => _pedidosDataPedidoFim;
  DateTime? get pedidosDataEntregaInicio => _pedidosDataEntregaInicio;
  DateTime? get pedidosDataEntregaFim => _pedidosDataEntregaFim;
  DateTime get semanaProgramacao => _semanaProgramacao;

  List<String> get metodosPagamento {
    final comTipo = _categorias.where((c) => c.cdTipo == 2).map((c) => c.nome).toList();
    if (comTipo.isNotEmpty) return comTipo;
    return _categorias.map((c) => c.nome).where((n) => n.trim().isNotEmpty).toList();
  }

  List<Pedido> get filteredPedidos => _getFilteredPedidos();

  List<ProgramacaoItem> getProgramacaoDia(int diaSemana) {
    return _programacao.where((item) => item.diaSemana == diaSemana).toList()
      ..sort((a, b) {
        final pedidoCompare = a.numeroPedido.compareTo(b.numeroPedido);
        if (pedidoCompare != 0) return pedidoCompare;
        return a.idPedidoItem.compareTo(b.idPedidoItem);
      });
  }

  Future<void> carregarDados() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        _carregarPedidos(),
        _carregarClientes(),
        _carregarProdutos(),
        _carregarTecidos(),
        _carregarCategorias(),
        carregarProgramacaoSemanal(_semanaProgramacao, notificar: false),
      ]);
    } catch (e) {
      _errorMessage = 'Erro ao carregar dados: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> carregarCatalogos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        _carregarClientes(),
        _carregarProdutos(),
        _carregarTecidos(),
        _carregarCategorias(),
      ]);
    } catch (e) {
      _errorMessage = 'Erro ao carregar catálogos: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> garantirCatalogosCarregados() async {
    if (_clientes.isNotEmpty &&
        _produtos.isNotEmpty &&
        _tecidos.isNotEmpty &&
        _categorias.isNotEmpty) {
      return;
    }
    await carregarCatalogos();
  }

  Future<void> _carregarPedidos() async {
    try {
      final response = await ApiClient.instance.get(Endpoints.pedidos);
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _pedidos = data.map((e) => Pedido.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      throw 'Erro ao carregar pedidos: $e';
    }
  }

  Future<void> _carregarClientes() async {
    try {
      final response = await ApiClient.instance.get(Endpoints.clientes);
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _clientes = data.map((e) => Cliente.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      throw 'Erro ao carregar clientes: $e';
    }
  }

  Future<void> _carregarProdutos() async {
    try {
      final response = await ApiClient.instance.get(Endpoints.produtos);
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _produtos = (data.map((e) => Produto.fromJson(e as Map<String, dynamic>)).toList())
            .where((p) => p.isAtivo)
            .toList();
      }
    } catch (e) {
      throw 'Erro ao carregar produtos: $e';
    }
  }

  Future<void> _carregarTecidos() async {
    try {
      final response = await ApiClient.instance.get(Endpoints.tecidos);
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _tecidos = data.map((e) => Tecido.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      throw 'Erro ao carregar tecidos: $e';
    }
  }

  Future<void> _carregarCategorias() async {
    try {
      final response = await ApiClient.instance.get(Endpoints.formasPagamento);
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _categorias = data.map((e) => Categoria.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      throw 'Erro ao carregar categorias: $e';
    }
  }

  void setPedidosSearch(String value) {
    _pedidosSearch = value;
    notifyListeners();
  }

  void setPedidosClienteFilter(String value) {
    _pedidosClienteFilter = value;
    notifyListeners();
  }

  void setPedidosStatusFilter(String value) {
    _pedidosStatusFilter = value;
    notifyListeners();
  }

  void setPedidosDataPedidoInicio(DateTime? value) {
    _pedidosDataPedidoInicio = value;
    notifyListeners();
  }

  void setPedidosDataPedidoFim(DateTime? value) {
    _pedidosDataPedidoFim = value;
    notifyListeners();
  }

  void setPedidosDataEntregaInicio(DateTime? value) {
    _pedidosDataEntregaInicio = value;
    notifyListeners();
  }

  void setPedidosDataEntregaFim(DateTime? value) {
    _pedidosDataEntregaFim = value;
    notifyListeners();
  }

  void setSemanaProgramacao(DateTime semana) {
    _semanaProgramacao = KronosDateUtils.startOfWeek(semana);
    notifyListeners();
  }

  void limparFiltros() {
    _pedidosSearch = '';
    _pedidosClienteFilter = 'todos';
    _pedidosStatusFilter = 'todos';
    _pedidosDataPedidoInicio = null;
    _pedidosDataPedidoFim = null;
    _pedidosDataEntregaInicio = null;
    _pedidosDataEntregaFim = null;
    notifyListeners();
  }

  List<Pedido> _getFilteredPedidos() {
    return _pedidos
        .where((pedido) {
          final texto = _pedidosSearch.toLowerCase();
          final matchTexto = texto.isEmpty ||
              pedido.codigo.toLowerCase().contains(texto) ||
              (pedido.nomeCliente?.toLowerCase().contains(texto) ?? false) ||
              (pedido.responsavel?.toLowerCase().contains(texto) ?? false) ||
              pedido.id.contains(texto);

          final matchStatus = _pedidosStatusFilter == 'todos' || pedido.status == _pedidosStatusFilter;

          final matchCliente = _pedidosClienteFilter == 'todos' ||
              pedido.idCliente == _pedidosClienteFilter;

          final pedidoDate = _parseDate(pedido.dataPedido);
          final entregaDate = _parseDate(pedido.dataEntrega);

          final matchDataPedido = _matchDateRange(
            pedidoDate,
            _pedidosDataPedidoInicio,
            _pedidosDataPedidoFim,
          );

          final matchDataEntrega = _matchDateRange(
            entregaDate,
            _pedidosDataEntregaInicio,
            _pedidosDataEntregaFim,
          );

          return matchTexto && matchCliente && matchStatus && matchDataPedido && matchDataEntrega;
        })
        .toList()
        ..sort((a, b) {
          final dateA = _parseDate(a.dataPedido)?.millisecondsSinceEpoch ?? 0;
          final dateB = _parseDate(b.dataPedido)?.millisecondsSinceEpoch ?? 0;
          final dateDiff = dateB.compareTo(dateA);
          if (dateDiff != 0) return dateDiff;
          return (b.codigo).compareTo(a.codigo);
        });
  }

  DateTime? _parseDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    try {
      if (dateStr.contains('T')) {
        return DateTime.parse(dateStr);
      } else if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateStr)) {
        return DateTime.parse(dateStr);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  bool _matchDateRange(DateTime? target, DateTime? start, DateTime? end) {
    if (start == null && end == null) return true;
    if (target == null) return false;

    final startDate = start != null ? DateTime(start.year, start.month, start.day) : null;
    final endDate = end != null ? DateTime(end.year, end.month, end.day, 23, 59, 59, 999) : null;
    final targetDate = target.millisecondsSinceEpoch;

    if (startDate != null && targetDate < startDate.millisecondsSinceEpoch) {
      return false;
    }
    if (endDate != null && targetDate > endDate.millisecondsSinceEpoch) {
      return false;
    }
    return true;
  }

  Map<String, double> getResumoFinanceiro() {
    double todos = 0;
    double entregues = 0;

    for (var pedido in filteredPedidos) {
      final total = pedido.vlTotalPedido;
      if (pedido.status != 'C') {
        todos += total;
      }
      if (pedido.status == 'E') {
        entregues += total;
      }
    }

    return {'todos': todos, 'entregues': entregues};
  }

  Future<void> criarPedido(Pedido pedido, List<PedidoItem> itens) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final payload = {
        'idCliente': pedido.idCliente,
        'dataPedido': pedido.dataPedido,
        'dataEntrega': pedido.dataEntrega,
        'metodoPagamento': pedido.metodoPagamento,
        'observacao': pedido.observacao,
        'vlTotalItens': pedido.vlTotalItens,
        'vlDesconto': pedido.vlDesconto,
        'vlAcrescimo': pedido.vlAcrescimo,
        'totalPedido': pedido.vlTotalPedido,
        'itens': itens.map((i) => {
          'idProduto': i.idProduto,
          'idTecido': i.idTecido,
          'quantidade': i.quantidade,
          'vlItem': i.vlItem,
          'vlDesconto': i.vlDesconto,
          'vlAcrescimo': i.vlAcrescimo,
          'vlTotal': i.totalCalculado,
        }).toList(),
      };

      final response = await ApiClient.instance.post(Endpoints.pedidos, data: payload);
      if (response.statusCode == 201) {
        await _carregarPedidos();
      }
    } catch (e) {
      _errorMessage = 'Erro ao criar pedido: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> atualizarPedido(String id, Pedido pedido, List<PedidoItem> itens) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final payload = {
        'idCliente': pedido.idCliente,
        'dataPedido': pedido.dataPedido,
        'dataEntrega': pedido.dataEntrega,
        'metodoPagamento': pedido.metodoPagamento,
        'observacao': pedido.observacao,
        'vlTotalItens': pedido.vlTotalItens,
        'vlDesconto': pedido.vlDesconto,
        'vlAcrescimo': pedido.vlAcrescimo,
        'totalPedido': pedido.vlTotalPedido,
        'itens': itens.map((i) => {
          'idProduto': i.idProduto,
          'idTecido': i.idTecido,
          'quantidade': i.quantidade,
          'vlItem': i.vlItem,
          'vlDesconto': i.vlDesconto,
          'vlAcrescimo': i.vlAcrescimo,
          'vlTotal': i.totalCalculado,
        }).toList(),
      };

      final response = await ApiClient.instance.put('${Endpoints.pedidos}/$id', data: payload);
      if (response.statusCode == 200) {
        await _carregarPedidos();
      }
    } catch (e) {
      _errorMessage = 'Erro ao atualizar pedido: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> cancelarPedido(String id) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final response = await ApiClient.instance.patch(
        '${Endpoints.pedidos}/$id/cancelar',
        data: {},
      );
      if (response.statusCode == 200) {
        await _carregarPedidos();
      }
    } catch (e) {
      _errorMessage = 'Erro ao cancelar pedido: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> atualizarStatusPedido(String id, String novoStatus) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final response = await ApiClient.instance.patch(
        '${Endpoints.pedidos}/$id/status',
        data: {'status': novoStatus},
      );
      if (response.statusCode == 200) {
        await _carregarPedidos();
      }
    } catch (e) {
      _errorMessage = 'Erro ao atualizar status: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Pedido?> carregarPedidoDetalhe(String id) async {
    try {
      final response = await ApiClient.instance.get('${Endpoints.pedidos}/$id');
      if (response.statusCode == 200) {
        final pedido = Pedido.fromJson(response.data as Map<String, dynamic>);
        return pedido;
      }
    } catch (e) {
      _errorMessage = 'Erro ao carregar pedido: $e';
    }
    return null;
  }

  Future<void> carregarProgramacaoSemanal(DateTime semana, {bool notificar = true}) async {
    _semanaProgramacao = KronosDateUtils.startOfWeek(semana);
    _isLoadingProgramacao = true;
    _errorMessage = null;
    if (notificar) notifyListeners();

    try {
      final response = await ApiClient.instance.get(
        Endpoints.programacao,
        queryParameters: {'semanaReferencia': _formatDateIso(_semanaProgramacao)},
      );
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        _programacao = data
            .map((e) => ProgramacaoItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      _errorMessage = 'Erro ao carregar programação: $e';
    } finally {
      _isLoadingProgramacao = false;
      notifyListeners();
    }
  }

  Future<bool> moverItemProgramacao(ProgramacaoItem item, int novoDiaSemana) async {
    if (item.diaSemana == novoDiaSemana) return true;

    try {
      await ApiClient.instance.patch(
        '${Endpoints.programacao}/${item.id}',
        data: {
          'diaSemana': novoDiaSemana,
          'semanaReferencia': _formatDateIso(_semanaProgramacao),
        },
      );

      _programacao = _programacao
          .map((p) => p.id == item.id ? p.copyWith(diaSemana: novoDiaSemana) : p)
          .toList();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erro ao mover item da programação: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> alocarItemProgramacao({
    required String idPedido,
    required String idPedidoItem,
    required String numeroPedido,
    required int diaSemana,
  }) async {
    try {
      final response = await ApiClient.instance.post(
        Endpoints.programacao,
        data: {
          'semanaReferencia': _formatDateIso(_semanaProgramacao),
          'diaSemana': diaSemana,
          'idPedido': idPedido,
          'idPedidoItem': idPedidoItem,
          'numeroPedido': numeroPedido,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        await carregarProgramacaoSemanal(_semanaProgramacao);
        return true;
      }
    } catch (e) {
      _errorMessage = 'Erro ao alocar item na programação: $e';
      notifyListeners();
    }
    return false;
  }

  String getProximoStatus(String currentStatus) {
    const transitions = {
      'A': 'P',
      'P': 'R',
      'R': 'E',
      'E': null,
      'C': null,
    };
    return transitions[currentStatus] ?? '';
  }

  String? getStatusAnterior(String currentStatus) {
    const transitions = {
      'A': null,
      'P': 'A',
      'R': 'P',
      'E': 'R',
      'C': null,
    };
    return transitions[currentStatus];
  }

  String formatarDinheiro(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  String formatarData(String? data) {
    if (data == null || data.isEmpty) return '-';
    final parsed = _parseDate(data);
    if (parsed == null) return data;
    return '${parsed.day.toString().padLeft(2, '0')}/${parsed.month.toString().padLeft(2, '0')}/${parsed.year}';
  }

  String _formatDateIso(DateTime data) {
    final year = data.year.toString().padLeft(4, '0');
    final month = data.month.toString().padLeft(2, '0');
    final day = data.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  void resetarProvider() {
    _pedidos = [];
    _clientes = [];
    _produtos = [];
    _tecidos = [];
    _categorias = [];
    _programacao = [];
    _isLoading = false;
    _isLoadingProgramacao = false;
    _errorMessage = null;
    limparFiltros();
  }
}
