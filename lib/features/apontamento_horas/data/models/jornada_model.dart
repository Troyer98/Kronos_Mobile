class JornadaModel {
  final int id;
  final int funcionarioId;
  final DateTime data;
  final DateTime? entrada;
  final DateTime? saidaAlmoco;
  final DateTime? retornoAlmoco;
  final DateTime? saida;
  final double? horasPrevistas;
  final double? horasTrabalhadas;
  final double? horasExtras;
  final String? observacao;

  const JornadaModel({
    required this.id,
    required this.funcionarioId,
    required this.data,
    this.entrada,
    this.saidaAlmoco,
    this.retornoAlmoco,
    this.saida,
    this.horasPrevistas,
    this.horasTrabalhadas,
    this.horasExtras,
    this.observacao,
  });

  factory JornadaModel.fromJson(Map<String, dynamic> json) => JornadaModel(
        id: json['id'] as int,
        funcionarioId: json['funcionario_id'] as int,
        data: DateTime.parse(json['data'] as String),
        entrada: json['entrada'] != null
            ? DateTime.parse(json['entrada'] as String)
            : null,
        saidaAlmoco: json['saida_almoco'] != null
            ? DateTime.parse(json['saida_almoco'] as String)
            : null,
        retornoAlmoco: json['retorno_almoco'] != null
            ? DateTime.parse(json['retorno_almoco'] as String)
            : null,
        saida: json['saida'] != null
            ? DateTime.parse(json['saida'] as String)
            : null,
        horasPrevistas: (json['horas_previstas'] as num?)?.toDouble(),
        horasTrabalhadas: (json['horas_trabalhadas'] as num?)?.toDouble(),
        horasExtras: (json['horas_extras'] as num?)?.toDouble(),
        observacao: json['observacao'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'funcionario_id': funcionarioId,
        'data': data.toIso8601String(),
        'entrada': entrada?.toIso8601String(),
        'saida_almoco': saidaAlmoco?.toIso8601String(),
        'retorno_almoco': retornoAlmoco?.toIso8601String(),
        'saida': saida?.toIso8601String(),
        'horas_previstas': horasPrevistas,
        'horas_trabalhadas': horasTrabalhadas,
        'horas_extras': horasExtras,
        'observacao': observacao,
      };

  bool get isCompleto => entrada != null && saida != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is JornadaModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
