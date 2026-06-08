import 'filial.dart';

class Empresa {
  final int id;
  final String razaoSocial;
  final String nomeFantasia;
  final String cnpj;
  final String? logo;
  final bool ativa;
  final List<Filial> filiais;
  final DateTime criadoEm;

  const Empresa({
    required this.id,
    required this.razaoSocial,
    required this.nomeFantasia,
    required this.cnpj,
    this.logo,
    this.ativa = true,
    this.filiais = const [],
    required this.criadoEm,
  });

  factory Empresa.fromJson(Map<String, dynamic> json) => Empresa(
        id: json['id'] as int,
        razaoSocial: json['razao_social'] as String,
        nomeFantasia: json['nome_fantasia'] as String,
        cnpj: json['cnpj'] as String,
        logo: json['logo'] as String?,
        ativa: json['ativa'] as bool? ?? true,
        filiais: (json['filiais'] as List<dynamic>?)
                ?.map((e) => Filial.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        criadoEm: DateTime.parse(json['criado_em'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'razao_social': razaoSocial,
        'nome_fantasia': nomeFantasia,
        'cnpj': cnpj,
        'logo': logo,
        'ativa': ativa,
        'filiais': filiais.map((f) => f.toJson()).toList(),
        'criado_em': criadoEm.toIso8601String(),
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Empresa && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Empresa(id: $id, nomeFantasia: $nomeFantasia, cnpj: $cnpj)';
}
