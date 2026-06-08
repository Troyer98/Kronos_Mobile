class Menu {
  final int id;
  final String titulo;
  final String? icone;
  final String? rota;
  final int? parentId;
  final int ordem;
  final bool ativo;
  final String? permissaoCodigo;
  final List<Menu> submenus;

  const Menu({
    required this.id,
    required this.titulo,
    this.icone,
    this.rota,
    this.parentId,
    this.ordem = 0,
    this.ativo = true,
    this.permissaoCodigo,
    this.submenus = const [],
  });

  factory Menu.fromJson(Map<String, dynamic> json) => Menu(
        id: json['id'] as int,
        titulo: json['titulo'] as String,
        icone: json['icone'] as String?,
        rota: json['rota'] as String?,
        parentId: json['parent_id'] as int?,
        ordem: json['ordem'] as int? ?? 0,
        ativo: json['ativo'] as bool? ?? true,
        permissaoCodigo: json['permissao_codigo'] as String?,
        submenus: (json['submenus'] as List<dynamic>?)
                ?.map((e) => Menu.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
        'icone': icone,
        'rota': rota,
        'parent_id': parentId,
        'ordem': ordem,
        'ativo': ativo,
        'permissao_codigo': permissaoCodigo,
        'submenus': submenus.map((m) => m.toJson()).toList(),
      };

  bool get hasSubmenus => submenus.isNotEmpty;
  bool get isParent => parentId == null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Menu && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Menu(id: $id, titulo: $titulo, rota: $rota)';
}
