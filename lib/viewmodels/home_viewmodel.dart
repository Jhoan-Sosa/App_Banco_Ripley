import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  // Datos del usuario
  final String _nombreUsuario = 'Jhoan';
  
  // Datos financieros
  final double _saldoTotal = 15250.75;
  final double _ingresosMes = 4850.00;
  final double _gastosMes = 1250.30;
  
  // Puntos Ripley
  final int _puntosRipley = 7000;

  String get nombreUsuario => _nombreUsuario;
  double get saldoTotal => _saldoTotal;
  double get ingresosMes => _ingresosMes;
  double get gastosMes => _gastosMes;
  int get puntosRipley => _puntosRipley;

  String get saldoFormateado => 'S/ ${_saldoTotal.toStringAsFixed(2)}';
  String get ingresosFormateado => '+ S/ ${_ingresosMes.toStringAsFixed(2)}';
  String get gastosFormateado => '- S/ ${_gastosMes.toStringAsFixed(2)}';

  // Datos de movimientos
  final List<Map<String, dynamic>> _movimientos = [
    {
      'descripcion': 'Transferencia recibida',
      'fecha': '15/05/2026',
      'monto': 1200.00,
      'tipo': 'ingreso',
    },
    {
      'descripcion': 'Pago de servicio',
      'fecha': '14/05/2026',
      'monto': 150.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Compra en Ripley',
      'fecha': '12/05/2026',
      'monto': 350.00,
      'tipo': 'gasto',
    },
    {
      'descripcion': 'Depósito nómina',
      'fecha': '10/05/2026',
      'monto': 3500.00,
      'tipo': 'ingreso',
    },
  ];

  List<Map<String, dynamic>> get movimientos => _movimientos;
  List<Map<String, dynamic>> get ultimosMovimientos => _movimientos.take(3).toList();
}