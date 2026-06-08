class Filial {
  final int id;
  final int empresaId;
  final String nome;
  final String cnpj;
  final String? endereco;
  final String? cidade;
  final String? estado;
  final bool ativa;
  final bool matriz;

  const Filial({
    required this.id,
    required this.empresaId,
    required this.nome,
    required this.cnpj,
    this.endereco,
    this.cidade,
    this.estado,
    this.ativa = true,
    this.matriz = false,
  });

  factory Filial.fromJson(Map<String, dynamic> json) => Filial(
        id: json['id'] as int,
        empresaId: json['empresa_id'] as int,
        nome: json['nome'] as String,
        cnpj: json['cnpj'] as String,
        endereco: json['endereco'] as String?,
        cidade: json['cidade'] as String?,
        estado: json['estado'] as String?,
        ativa: json['ativa'] as bool? ?? true,
        matriz: json['matriz'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'empresa_id': empresaId,
        'nome': nome,
        'cnpj': cnpj,
        'endereco': endereco,
        'cidade': cidade,
        'estado': estado,
        'ativa': ativa,
        'matriz': matriz,
      };

  String get cidadeEstado =>
      [cidade, estado].where((e) => e != null && e.isNotEmpty).join(' - ');

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Filial && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Filial(id: $id, nome: $nome)';
}
