class Permissao {
  final int id;
  final String codigo;
  final String descricao;
  final String modulo;
  final bool ativo;

  const Permissao({
    required this.id,
    required this.codigo,
    required this.descricao,
    required this.modulo,
    this.ativo = true,
  });

  factory Permissao.fromJson(Map<String, dynamic> json) => Permissao(
        id: json['id'] as int,
        codigo: json['codigo'] as String,
        descricao: json['descricao'] as String,
        modulo: json['modulo'] as String,
        ativo: json['ativo'] as bool? ?? true,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'codigo': codigo,
        'descricao': descricao,
        'modulo': modulo,
        'ativo': ativo,
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Permissao && other.codigo == codigo;

  @override
  int get hashCode => codigo.hashCode;

  @override
  String toString() => 'Permissao(codigo: $codigo, modulo: $modulo)';
}
