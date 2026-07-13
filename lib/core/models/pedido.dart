class Pedido {
  final String id;
  final String codigo;
  final String idCliente;
  final String? nomeCliente;
  final String? responsavel;
  final String dataCadastro;
  final String dataPedido;
  final String? dataEntrega;
  final double vlTotalItens;
  final double vlDesconto;
  final double vlAcrescimo;
  final double vlTotalPedido;
  final String? metodoPagamento;
  final String? observacao;
  final String status; // A=Aberto, P=Produção, R=Pronto, E=Entregue, C=Cancelado
  final int? qtdItens;
  final List<PedidoItem>? itens;

  Pedido({
    required this.id,
    required this.codigo,
    required this.idCliente,
    this.nomeCliente,
    this.responsavel,
    required this.dataCadastro,
    required this.dataPedido,
    this.dataEntrega,
    required this.vlTotalItens,
    required this.vlDesconto,
    required this.vlAcrescimo,
    required this.vlTotalPedido,
    this.metodoPagamento,
    this.observacao,
    required this.status,
    this.qtdItens,
    this.itens,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    final itensJson = json['itens'] ?? json['items'];
    return Pedido(
      id: json['id']?.toString() ?? '',
      codigo: json['codigo']?.toString() ?? json['numeroPedido']?.toString() ?? '',
      idCliente: json['idCliente']?.toString() ?? json['id_cliente']?.toString() ?? '',
      nomeCliente: json['nomeCliente']?.toString() ?? json['nome_cliente']?.toString(),
      responsavel: json['responsavel']?.toString(),
      dataCadastro: json['dataCadastro']?.toString() ?? json['data_cadastro']?.toString() ?? '',
      dataPedido: json['dataPedido']?.toString() ?? json['data_pedido']?.toString() ?? '',
      dataEntrega: json['dataEntrega']?.toString() ?? json['data_entrega']?.toString(),
      vlTotalItens: _parseDouble(json['vlTotalItens'] ?? json['vl_total_itens']),
      vlDesconto: _parseDouble(json['vlDesconto'] ?? json['vl_desconto']),
      vlAcrescimo: _parseDouble(json['vlAcrescimo'] ?? json['vl_acrescimo']),
      vlTotalPedido: _parseDouble(json['vlTotalPedido'] ?? json['totalPedido'] ?? json['total_pedido']),
      metodoPagamento: json['metodoPagamento']?.toString() ?? json['metodo_pagamento']?.toString(),
      observacao: json['observacao']?.toString(),
      status: (json['status']?.toString() ?? 'A').toUpperCase(),
      qtdItens: (json['qtdItens'] as num?)?.toInt() ?? (json['qtd_itens'] as num?)?.toInt(),
      itens: (itensJson as List<dynamic>?)
          ?.map((i) => PedidoItem.fromJson(i as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'codigo': codigo,
    'idCliente': idCliente,
    'nomeCliente': nomeCliente,
    'responsavel': responsavel,
    'dataCadastro': dataCadastro,
    'dataPedido': dataPedido,
    'dataEntrega': dataEntrega,
    'vlTotalItens': vlTotalItens,
    'vlDesconto': vlDesconto,
    'vlAcrescimo': vlAcrescimo,
    'vlTotalPedido': vlTotalPedido,
    'metodoPagamento': metodoPagamento,
    'observacao': observacao,
    'status': status,
    'qtdItens': qtdItens,
    'itens': itens?.map((i) => i.toJson()).toList(),
  };

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  String getStatusLabel() {
    const labels = {
      'A': 'Aberto',
      'P': 'Produção',
      'R': 'Pronto',
      'E': 'Entregue',
      'C': 'Cancelado',
    };
    return labels[status] ?? status;
  }

  bool get isAberto => status == 'A';
  bool get isProducao => status == 'P';
  bool get isPronto => status == 'R';
  bool get isEntregue => status == 'E';
  bool get isCancelado => status == 'C';

  Pedido copyWith({
    String? id,
    String? codigo,
    String? idCliente,
    String? nomeCliente,
    String? responsavel,
    String? dataCadastro,
    String? dataPedido,
    String? dataEntrega,
    double? vlTotalItens,
    double? vlDesconto,
    double? vlAcrescimo,
    double? vlTotalPedido,
    String? metodoPagamento,
    String? observacao,
    String? status,
    int? qtdItens,
    List<PedidoItem>? itens,
  }) {
    return Pedido(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      idCliente: idCliente ?? this.idCliente,
      nomeCliente: nomeCliente ?? this.nomeCliente,
      responsavel: responsavel ?? this.responsavel,
      dataCadastro: dataCadastro ?? this.dataCadastro,
      dataPedido: dataPedido ?? this.dataPedido,
      dataEntrega: dataEntrega ?? this.dataEntrega,
      vlTotalItens: vlTotalItens ?? this.vlTotalItens,
      vlDesconto: vlDesconto ?? this.vlDesconto,
      vlAcrescimo: vlAcrescimo ?? this.vlAcrescimo,
      vlTotalPedido: vlTotalPedido ?? this.vlTotalPedido,
      metodoPagamento: metodoPagamento ?? this.metodoPagamento,
      observacao: observacao ?? this.observacao,
      status: status ?? this.status,
      qtdItens: qtdItens ?? this.qtdItens,
      itens: itens ?? this.itens,
    );
  }
}

class PedidoItem {
  final String id;
  final String idPedido;
  final String idProduto;
  final String? dsProduto;
  final String? idTecido;
  final int quantidade;
  final double vlItem;
  final double vlDesconto;
  final double vlAcrescimo;
  final double vlTotal;

  PedidoItem({
    required this.id,
    required this.idPedido,
    required this.idProduto,
    this.dsProduto,
    this.idTecido,
    required this.quantidade,
    required this.vlItem,
    required this.vlDesconto,
    required this.vlAcrescimo,
    required this.vlTotal,
  });

  factory PedidoItem.fromJson(Map<String, dynamic> json) {
    return PedidoItem(
      id: json['id']?.toString() ?? '',
      idPedido: json['idPedido']?.toString() ?? json['id_pedido']?.toString() ?? '',
      idProduto: json['idProduto']?.toString() ?? json['id_produto']?.toString() ?? '',
      dsProduto: json['dsProduto']?.toString() ?? json['ds_produto']?.toString() ?? json['produto']?.toString(),
      idTecido: json['idTecido']?.toString() ?? json['id_tecido']?.toString(),
      quantidade: (json['quantidade'] as num?)?.toInt() ?? 0,
      vlItem: Pedido._parseDouble(json['vlItem'] ?? json['vl_item']),
      vlDesconto: Pedido._parseDouble(json['vlDesconto'] ?? json['vl_desconto']),
      vlAcrescimo: Pedido._parseDouble(json['vlAcrescimo'] ?? json['vl_acrescimo']),
      vlTotal: Pedido._parseDouble(json['vlTotal'] ?? json['vl_total']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'idPedido': idPedido,
    'idProduto': idProduto,
    'dsProduto': dsProduto,
    'idTecido': idTecido,
    'quantidade': quantidade,
    'vlItem': vlItem,
    'vlDesconto': vlDesconto,
    'vlAcrescimo': vlAcrescimo,
    'vlTotal': vlTotal,
  };

  double get totalCalculado => (quantidade * vlItem) - vlDesconto + vlAcrescimo;
}

class ProgramacaoItem {
  final String id;
  final String semanaReferencia;
  final int diaSemana;
  final String idPedido;
  final String idPedidoItem;
  final String numeroPedido;
  final String? nomeCliente;
  final String? nomeProduto;
  final String? nomeTecido;
  final int quantidade;

  ProgramacaoItem({
    required this.id,
    required this.semanaReferencia,
    required this.diaSemana,
    required this.idPedido,
    required this.idPedidoItem,
    required this.numeroPedido,
    this.nomeCliente,
    this.nomeProduto,
    this.nomeTecido,
    required this.quantidade,
  });

  factory ProgramacaoItem.fromJson(Map<String, dynamic> json) {
    return ProgramacaoItem(
      id: json['id']?.toString() ?? '',
      semanaReferencia: json['semanaReferencia']?.toString() ??
          json['semana_referencia']?.toString() ??
          '',
      diaSemana: (json['diaSemana'] as num?)?.toInt() ??
          (json['dia_semana'] as num?)?.toInt() ??
          1,
      idPedido: json['idPedido']?.toString() ?? json['id_pedido']?.toString() ?? '',
      idPedidoItem: json['idPedidoItem']?.toString() ??
          json['id_pedido_item']?.toString() ??
          '',
      numeroPedido: json['numeroPedido']?.toString() ??
          json['numero_pedido']?.toString() ??
          '',
      nomeCliente: json['nomeCliente']?.toString() ?? json['nome_cliente']?.toString(),
      nomeProduto: json['nomeProduto']?.toString() ?? json['nome_produto']?.toString(),
      nomeTecido: json['nomeTecido']?.toString() ?? json['nome_tecido']?.toString(),
      quantidade: (json['quantidade'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'semanaReferencia': semanaReferencia,
    'diaSemana': diaSemana,
    'idPedido': idPedido,
    'idPedidoItem': idPedidoItem,
    'numeroPedido': numeroPedido,
    'nomeCliente': nomeCliente,
    'nomeProduto': nomeProduto,
    'nomeTecido': nomeTecido,
    'quantidade': quantidade,
  };

  ProgramacaoItem copyWith({
    String? id,
    String? semanaReferencia,
    int? diaSemana,
    String? idPedido,
    String? idPedidoItem,
    String? numeroPedido,
    String? nomeCliente,
    String? nomeProduto,
    String? nomeTecido,
    int? quantidade,
  }) {
    return ProgramacaoItem(
      id: id ?? this.id,
      semanaReferencia: semanaReferencia ?? this.semanaReferencia,
      diaSemana: diaSemana ?? this.diaSemana,
      idPedido: idPedido ?? this.idPedido,
      idPedidoItem: idPedidoItem ?? this.idPedidoItem,
      numeroPedido: numeroPedido ?? this.numeroPedido,
      nomeCliente: nomeCliente ?? this.nomeCliente,
      nomeProduto: nomeProduto ?? this.nomeProduto,
      nomeTecido: nomeTecido ?? this.nomeTecido,
      quantidade: quantidade ?? this.quantidade,
    );
  }
}
