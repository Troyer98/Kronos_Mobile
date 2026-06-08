import 'package:flutter/foundation.dart';
import '../core/api/api_client.dart';
import '../core/utils/formatter.dart';

class DashboardProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  // Dados do dashboard
  double _vendasHojeValor = 0;
  double _totalReceberValor = 0;
  double _totalPagarValor = 0;
  int _pedidosAbertos = 0;
  double _horasTrabalhadasHoje = 0;
  double _horasPrevistasHoje = 0;
  double _horasExtrasHoje = 0;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get vendasHoje => Formatter.currencyCompact(_vendasHojeValor);
  String get totalReceber => Formatter.currencyCompact(_totalReceberValor);
  String get totalPagar => Formatter.currencyCompact(_totalPagarValor);
  int get pedidosAbertos => _pedidosAbertos;
  String get horasTrabalhadasHoje =>
      '${_horasTrabalhadasHoje.toStringAsFixed(0)}h';
  String get horasPrevistasHoje =>
      '${_horasPrevistasHoje.toStringAsFixed(0)}h';
  String get horasExtrasHoje =>
      '${_horasExtrasHoje.toStringAsFixed(0)}h';

  Future<void> loadDashboard() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: replace with real API calls
      await Future.delayed(const Duration(milliseconds: 800));
      _vendasHojeValor = 12500.0;
      _totalReceberValor = 85000.0;
      _totalPagarValor = 32000.0;
      _pedidosAbertos = 14;
      _horasTrabalhadasHoje = 6.5;
      _horasPrevistasHoje = 8.0;
      _horasExtrasHoje = 0.5;
    } catch (e) {
      _errorMessage = 'Erro ao carregar dashboard';
      if (kDebugMode) debugPrint('[Dashboard] $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
