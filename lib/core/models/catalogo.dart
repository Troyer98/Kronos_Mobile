class Cliente {
  final String id;
  final String nome;
  final String? apelido;
  final String? cnpj;
  final String? telefone;
  final String? responsavel;

  Cliente({
    required this.id,
    required this.nome,
    this.apelido,
    this.cnpj,
    this.telefone,
    this.responsavel,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      id: json['id']?.toString() ?? '',
      nome: json['nome']?.toString() ?? '',
      apelido: json['apelido']?.toString(),
      cnpj: json['cnpj']?.toString(),
      telefone: json['telefone']?.toString(),
      responsavel: json['responsavel']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nome': nome,
    'apelido': apelido,
    'cnpj': cnpj,
    'telefone': telefone,
    'responsavel': responsavel,
  };
}

class Produto {
  final int id;
  final String dataCadastro;
  final String dsProduto;
  final String? apelido;
  final String? tamanho;
  final double vlProduto;
  final String tipo; // Box, Cabeceira, Apoio, Especial
  final String status; // A, I

  Produto({
    required this.id,
    required this.dataCadastro,
    required this.dsProduto,
    this.apelido,
    this.tamanho,
    required this.vlProduto,
    required this.tipo,
    required this.status,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      dataCadastro: json['dataCadastro']?.toString() ?? '',
      dsProduto: json['dsProduto']?.toString() ?? '',
      apelido: json['apelido']?.toString(),
      tamanho: json['tamanho']?.toString(),
      vlProduto: _parseDouble(json['vlProduto']),
      tipo: json['tipo']?.toString() ?? 'Especial',
      status: json['status']?.toString() ?? 'A',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'dataCadastro': dataCadastro,
    'dsProduto': dsProduto,
    'apelido': apelido,
    'tamanho': tamanho,
    'vlProduto': vlProduto,
    'tipo': tipo,
    'status': status,
  };

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  bool get isAtivo => status == 'A';
}

class Tecido {
  final int id;
  final String dataCadastro;
  final String dsCodigo;
  final String nmTecido;

  Tecido({
    required this.id,
    required this.dataCadastro,
    required this.dsCodigo,
    required this.nmTecido,
  });

  factory Tecido.fromJson(Map<String, dynamic> json) {
    return Tecido(
      id: (json['id'] as num?)?.toInt() ?? 0,
      dataCadastro: json['dataCadastro']?.toString() ?? '',
      dsCodigo: json['dsCodigo']?.toString() ?? '',
      nmTecido: json['nmTecido']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'dataCadastro': dataCadastro,
    'dsCodigo': dsCodigo,
    'nmTecido': nmTecido,
  };

  String get fullLabel => '$dsCodigo - $nmTecido';
}

class Categoria {
  final String id;
  final String nome;
  final int? cdTipo;
  final String? tipoDescricao;

  Categoria({
    required this.id,
    required this.nome,
    this.cdTipo,
    this.tipoDescricao,
  });

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      id: json['id']?.toString() ?? '',
      nome: json['nome']?.toString() ?? '',
      cdTipo: (json['cdTipo'] as num?)?.toInt(),
      tipoDescricao: json['tipoDescricao']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nome': nome,
    'cdTipo': cdTipo,
    'tipoDescricao': tipoDescricao,
  };

  bool get isReceber => cdTipo == 2;
  bool get isPagar => cdTipo == 1;
}
