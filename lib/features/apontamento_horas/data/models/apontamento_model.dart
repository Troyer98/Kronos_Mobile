class ApontamentoModel {
  final int id;
  final int funcionarioId;
  final int? pedidoId;
  final String? setor;
  final String? atividade;
  final DateTime dataInicio;
  final DateTime? dataFim;
  final double? horasTrabalhadas;
  final String? observacao;
  final DateTime criadoEm;

  const ApontamentoModel({
    required this.id,
    required this.funcionarioId,
    this.pedidoId,
    this.setor,
    this.atividade,
    required this.dataInicio,
    this.dataFim,
    this.horasTrabalhadas,
    this.observacao,
    required this.criadoEm,
  });

  factory ApontamentoModel.fromJson(Map<String, dynamic> json) => ApontamentoModel(
        id: json['id'] as int,
        funcionarioId: json['funcionario_id'] as int,
        pedidoId: json['pedido_id'] as int?,
        setor: json['setor'] as String?,
        atividade: json['atividade'] as String?,
        dataInicio: DateTime.parse(json['data_inicio'] as String),
        dataFim: json['data_fim'] != null
            ? DateTime.parse(json['data_fim'] as String)
            : null,
        horasTrabalhadas: (json['horas_trabalhadas'] as num?)?.toDouble(),
        observacao: json['observacao'] as String?,
        criadoEm: DateTime.parse(json['criado_em'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'funcionario_id': funcionarioId,
        'pedido_id': pedidoId,
        'setor': setor,
        'atividade': atividade,
        'data_inicio': dataInicio.toIso8601String(),
        'data_fim': dataFim?.toIso8601String(),
        'horas_trabalhadas': horasTrabalhadas,
        'observacao': observacao,
        'criado_em': criadoEm.toIso8601String(),
      };

  bool get isEmAndamento => dataFim == null;

  Duration? get duracao =>
      dataFim != null ? dataFim!.difference(dataInicio) : null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is ApontamentoModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
