import 'package:flutter/foundation.dart';
import '../core/models/empresa.dart';
import '../core/models/filial.dart';
import '../core/services/storage_service.dart';
import '../core/constants/storage_keys.dart';

class EmpresaProvider extends ChangeNotifier {
  Empresa? _empresa;
  Filial? _filialAtiva;
  bool _isLoading = false;

  Empresa? get empresa => _empresa;
  Filial? get filialAtiva => _filialAtiva;
  bool get isLoading => _isLoading;
  String get empresaNome => _empresa?.nomeFantasia ?? '';
  String get filialNome => _filialAtiva?.nome ?? '';

  void setEmpresa(Empresa empresa) {
    _empresa = empresa;
    notifyListeners();
  }

  void setFilialAtiva(Filial filial) {
    _filialAtiva = filial;
    StorageService.instance.setString(StorageKeys.filialId, filial.id.toString());
    StorageService.instance.setString(StorageKeys.filialNome, filial.nome);
    notifyListeners();
  }

  void clear() {
    _empresa = null;
    _filialAtiva = null;
    notifyListeners();
  }

  List<Filial> get filiais => _empresa?.filiais ?? [];
}
