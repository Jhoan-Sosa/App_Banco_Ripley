import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomeViewModel extends ChangeNotifier {
  final ApiService _api = ApiService();
  
  String _nombreUsuario = 'Usuario';
  double _saldoTotal = 15250.75;
  int _puntosRipley = 7000;
  
  bool _isLoading = false;
  String? _errorMessage;

  String get nombreUsuario => _nombreUsuario;
  double get saldoTotal => _saldoTotal;
  int get puntosRipley => _puntosRipley;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get saldoFormateado => 'S/ ${_saldoTotal.toStringAsFixed(2)}';

  // Datos de movimientos
  final List<Map<String, dynamic>> _movimientos = [
    {
      'descripcion': 'Transferencia recibida',
      'fecha': '15/06/2026',
      'monto': 1200.00,
      'tipo': 'ingreso',
    },
    {
      'descripcion': 'Pago de servicio',
      'fecha': '14/06/2026',
      'monto': 150.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Compra en Ripley',
      'fecha': '12/06/2026',
      'monto': 350.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Depósito nómina',
      'fecha': '10/06/2026',
      'monto': 3500.00,
      'tipo': 'ingreso',
    },
    {
      'descripcion': 'Pago de crédito',
      'fecha': '08/06/2026',
      'monto': 450.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Transferencia a cuenta',
      'fecha': '05/06/2026',
      'monto': 200.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Abono por inversión',
      'fecha': '01/06/2026',
      'monto': 800.00,
      'tipo': 'ingreso',
    },
  ];

  List<Map<String, dynamic>> get movimientos => _movimientos;
  List<Map<String, dynamic>> get ultimosMovimientos => _movimientos.take(3).toList();

  // ✅ Cargar datos del cliente desde el backend
  Future<void> cargarDatosCliente() async {
    _isLoading = true;
    notifyListeners();

    try {
      final perfil = await _api.getPerfil();
      _nombreUsuario = '${perfil['nombres']} ${perfil['apellidos']}'.trim();
      
      // Cargar saldo desde cuentas
      final cuentas = await _api.getCuentas();
      if (cuentas.isNotEmpty) {
        // Sumar el saldo de todas las cuentas
        double totalSaldo = 0;
        for (var cuenta in cuentas) {
          totalSaldo += (cuenta['saldo_capital'] ?? 0) as double;
        }
        _saldoTotal = totalSaldo;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleSaldo() {
    // Este método se maneja en el widget de la tarjeta
    notifyListeners();
  }
}