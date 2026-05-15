import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool validateLogin(String email, String password) {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simular tiempo de carga
    Future.delayed(const Duration(milliseconds: 500), () {
      _isLoading = false;
      notifyListeners();
    });

    // Validaciones
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Por favor completa todos los campos';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (password.length < 3) {
      _errorMessage = 'La contraseña debe tener al menos 3 caracteres';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _isLoading = false;
    notifyListeners();
    return true;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}