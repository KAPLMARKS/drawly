import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

// Сервис проверки интернет-соединения.
class ConnectivityService extends ChangeNotifier {
  static final ConnectivityService _instance = ConnectivityService._internal();

  factory ConnectivityService() => _instance;
  
  ConnectivityService._internal();
  
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  
  bool _hasConnection = true;

  bool get hasConnection => _hasConnection;

  Future<void> init() async {
    final results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(results);
    
    _subscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<bool> checkConnection() async {
    final results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(results);
    return _hasConnection;
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    final wasConnected = _hasConnection;
    
    _hasConnection = results.isNotEmpty && 
        !results.every((r) => r == ConnectivityResult.none);

    if (wasConnected != _hasConnection) {
      notifyListeners();
    }
  }


  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
