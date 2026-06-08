class FuncionarioModel {
  final int id;
  final String nome;
  final String? cpf;
  final String? cargo;
  final String? setor;
  final String? email;
  final String? telefone;
  final String? avatar;
  final bool ativo;
  final DateTime admissao;

  const FuncionarioModel({
    required this.id,
    required this.nome,
    this.cpf,
    this.cargo,
    this.setor,
    this.email,
    this.telefone,
    this.avatar,
    this.ativo = true,
    required this.admissao,
  });

  factory FuncionarioModel.fromJson(Map<String, dynamic> json) => FuncionarioModel(
        id: json['id'] as int,
        nome: json['nome'] as String,
        cpf: json['cpf'] as String?,
        cargo: json['cargo'] as String?,
        setor: json['setor'] as String?,
        email: json['email'] as String?,
        telefone: json['telefone'] as String?,
        avatar: json['avatar'] as String?,
        ativo: json['ativo'] as bool? ?? true,
        admissao: DateTime.parse(json['admissao'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nome': nome,
        'cpf': cpf,
        'cargo': cargo,
        'setor': setor,
        'email': email,
        'telefone': telefone,
        'avatar': avatar,
        'ativo': ativo,
        'admissao': admissao.toIso8601String(),
      };

  String get iniciais {
    final partes = nome.trim().split(' ');
    if (partes.length == 1) return partes[0][0].toUpperCase();
    return '${partes[0][0]}${partes.last[0]}'.toUpperCase();
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is FuncionarioModel && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'FuncionarioModel(id: $id, nome: $nome)';
}
