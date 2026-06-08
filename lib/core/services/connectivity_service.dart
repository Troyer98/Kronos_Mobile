import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

class ConnectivityService {
  static ConnectivityService? _instance;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  final _statusController = StreamController<bool>.broadcast();
  bool _isConnected = true;

  ConnectivityService._internal();

  static ConnectivityService get instance {
    _instance ??= ConnectivityService._internal();
    return _instance!;
  }

  Stream<bool> get statusStream => _statusController.stream;
  bool get isConnected => _isConnected;

  Future<void> init() async {
    final result = await _connectivity.checkConnectivity();
    _isConnected = _isConnectedFromResult(result);

    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      final connected = _isConnectedFromResult(results);
      if (connected != _isConnected) {
        _isConnected = connected;
        _statusController.add(_isConnected);
        if (kDebugMode) {
          debugPrint('[Connectivity] ${_isConnected ? 'Online' : 'Offline'}');
        }
      }
    });
  }

  bool _isConnectedFromResult(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);

  void dispose() {
    _subscription.cancel();
    _statusController.close();
  }
}
