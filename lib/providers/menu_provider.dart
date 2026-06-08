import 'package:flutter/foundation.dart';
import '../core/models/menu.dart';
import '../core/api/api_client.dart';
import '../core/api/endpoints.dart';

class MenuProvider extends ChangeNotifier {
  List<Menu> _menus = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Menu> get menus => _menus;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Menu> get menusRaiz => _menus.where((m) => m.isParent).toList()
    ..sort((a, b) => a.ordem.compareTo(b.ordem));

  Future<void> loadMenus() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiClient.instance.get(Endpoints.menus);
      final data = response.data as List<dynamic>;
      _menus = data.map((e) => Menu.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      _errorMessage = 'Erro ao carregar menu';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Menu> getSubmenus(int parentId) =>
      _menus.where((m) => m.parentId == parentId).toList()
        ..sort((a, b) => a.ordem.compareTo(b.ordem));

  bool hasMenu(String rota) => _menus.any((m) => m.rota == rota && m.ativo);

  void clear() {
    _menus = [];
    notifyListeners();
  }
}
