import 'permissao.dart';

class Usuario {
  final int id;
  final String nome;
  final String email;
  final String? avatar;
  final bool ativo;
  final List<Permissao> permissoes;
  final DateTime criadoEm;
  final DateTime? atualizadoEm;

  const Usuario({
    required this.id,
    required this.nome,
    required this.email,
    this.avatar,
    this.ativo = true,
    this.permissoes = const [],
    required this.criadoEm,
    this.atualizadoEm,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) => Usuario(
        id: json['id'] as int,
        nome: json['nome'] as String,
        email: json['email'] as String,
        avatar: json['avatar'] as String?,
        ativo: json['ativo'] as bool? ?? true,
        permissoes: (json['permissoes'] as List<dynamic>?)
                ?.map((e) => Permissao.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        criadoEm: DateTime.parse(json['criado_em'] as String),
        atualizadoEm: json['atualizado_em'] != null
            ? DateTime.parse(json['atualizado_em'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nome': nome,
        'email': email,
        'avatar': avatar,
        'ativo': ativo,
        'permissoes': permissoes.map((p) => p.toJson()).toList(),
        'criado_em': criadoEm.toIso8601String(),
        'atualizado_em': atualizadoEm?.toIso8601String(),
      };

  Usuario copyWith({
    int? id,
    String? nome,
    String? email,
    String? avatar,
    bool? ativo,
    List<Permissao>? permissoes,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) =>
      Usuario(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        email: email ?? this.email,
        avatar: avatar ?? this.avatar,
        ativo: ativo ?? this.ativo,
        permissoes: permissoes ?? this.permissoes,
        criadoEm: criadoEm ?? this.criadoEm,
        atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      );

  bool hasPermission(String codigo) =>
      permissoes.any((p) => p.codigo == codigo && p.ativo);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Usuario && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Usuario(id: $id, nome: $nome, email: $email)';
}
