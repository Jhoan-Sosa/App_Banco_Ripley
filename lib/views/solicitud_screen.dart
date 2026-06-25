import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../viewmodels/login_viewmodel.dart';
import '../widgets/logo_ripley.dart';

class SolicitudScreen extends StatefulWidget {
  const SolicitudScreen({super.key});

  @override
  State<SolicitudScreen> createState() => _SolicitudScreenState();
}

class _SolicitudScreenState extends State<SolicitudScreen> {
  final _montoController = TextEditingController();
  final _plazoController = TextEditingController();
  final _destinoController = TextEditingController();
  final _api = ApiService();
  bool _isLoading = false;
  String? _mensaje;
  
  String _tipoTEA = '43.92% (sin seguro)';
  String _garantia = 'sin_garantia';
  double _cuotaEstimada = 0.0;

  @override
  void dispose() {
    _montoController.dispose();
    _plazoController.dispose();
    _destinoController.dispose();
    super.dispose();
  }

  void _calcularCuota() {
    final monto = double.tryParse(_montoController.text) ?? 0;
    final plazo = int.tryParse(_plazoController.text) ?? 0;
    
    if (monto <= 0 || plazo <= 0) {
      setState(() => _cuotaEstimada = 0.0);
      return;
    }

    final tea = _tipoTEA.contains('43.92') ? 0.4392 : 0.4092;
    final tem = pow(1 + tea, 1 / 12).toDouble() - 1;
    final factor = pow(1 + tem, plazo).toDouble();
    final cuota = monto * (tem * factor) / (factor - 1);
    
    setState(() => _cuotaEstimada = cuota.isFinite ? cuota : 0.0);
  }

  Future<void> _enviarSolicitud() async {
    final monto = double.tryParse(_montoController.text);
    final plazo = int.tryParse(_plazoController.text);

    if (monto == null || monto <= 0) {
      setState(() => _mensaje = '⚠️ Ingresa un monto válido');
      return;
    }
    if (plazo == null || plazo <= 0) {
      setState(() => _mensaje = '⚠️ Ingresa un plazo válido');
      return;
    }

    setState(() {
      _isLoading = true;
      _mensaje = null;
    });

    try {
      final loginVM = context.read<LoginViewModel>();
      final dni = loginVM.dni ?? '71127716';

      final data = {
        'numero_documento': dni,
        'nombres': 'Cliente',
        'apellidos': 'Demo',
        'monto_solicitado': monto,
        'plazo_meses': plazo,
        'destino_credito': _destinoController.text.trim().isEmpty
            ? 'Capital de trabajo'
            : _destinoController.text.trim(),
        'moneda': 'PEN',
        'tipo_cuota': 'mensual',
        'garantia': _garantia,
        'tea_referencial': _tipoTEA.contains('43.92') ? 43.92 : 40.92,
        'cuota_estimada': _cuotaEstimada,
      };

      final result = await _api.crearSolicitud(data);
      setState(() {
        _mensaje = '✅ Solicitud registrada: ${result['numero_expediente']}';
        _montoController.clear();
        _plazoController.clear();
        _destinoController.clear();
        _cuotaEstimada = 0.0;
      });
    } catch (e) {
      setState(() => _mensaje = '❌ Error: ${e.toString().replaceAll('Exception: ', '')}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const LogoRipley(size: 24),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Solicitar Crédito',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📝 Nueva Solicitud de Crédito',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: RipleyColors.purple,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Completa los datos para solicitar tu crédito empresarial',
                        style: TextStyle(
                          fontSize: 14,
                          color: RipleyColors.grayDark,
                        ),
                      ),
                      const SizedBox(height: 20),

                      TextField(
                        controller: _montoController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _calcularCuota(),
                        decoration: const InputDecoration(
                          labelText: 'Monto solicitado (S/)',
                          hintText: 'Ej. 5000',
                          prefixIcon: Icon(Icons.attach_money),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),

                      TextField(
                        controller: _plazoController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _calcularCuota(),
                        decoration: const InputDecoration(
                          labelText: 'Plazo (meses)',
                          hintText: 'Ej. 12',
                          prefixIcon: Icon(Icons.calendar_month),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        value: _tipoTEA,
                        decoration: const InputDecoration(
                          labelText: 'Tipo de TEA',
                          prefixIcon: Icon(Icons.percent),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: '43.92% (sin seguro)',
                            child: Text('43.92% (sin seguro de desgravamen)'),
                          ),
                          DropdownMenuItem(
                            value: '40.92% (con seguro)',
                            child: Text('40.92% (con seguro de desgravamen)'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() => _tipoTEA = value!);
                          _calcularCuota();
                        },
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        value: _garantia,
                        decoration: const InputDecoration(
                          labelText: 'Garantía',
                          prefixIcon: Icon(Icons.security),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'sin_garantia',
                            child: Text('Sin garantía'),
                          ),
                          DropdownMenuItem(
                            value: 'hipotecaria',
                            child: Text('Hipotecaria'),
                          ),
                          DropdownMenuItem(
                            value: 'vehicular',
                            child: Text('Vehicular'),
                          ),
                          DropdownMenuItem(
                            value: 'prendaria',
                            child: Text('Prendaria'),
                          ),
                          DropdownMenuItem(
                            value: 'aval',
                            child: Text('Aval'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() => _garantia = value!);
                        },
                      ),
                      const SizedBox(height: 16),

                      TextField(
                        controller: _destinoController,
                        decoration: const InputDecoration(
                          labelText: 'Destino del crédito',
                          hintText: 'Ej. Capital de trabajo',
                          prefixIcon: Icon(Icons.business_center),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),

                      if (_cuotaEstimada > 0)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: RipleyColors.purple.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: RipleyColors.purple.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calculate,
                                color: RipleyColors.purple,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Cuota mensual estimada',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: RipleyColors.grayDark,
                                      ),
                                    ),
                                    Text(
                                      'S/ ${_cuotaEstimada.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: RipleyColors.purple,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 20),

                      if (_mensaje != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _mensaje!.contains('✅')
                                ? Colors.green.withOpacity(0.1)
                                : Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _mensaje!.contains('✅')
                                  ? Colors.green
                                  : Colors.red,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            _mensaje!,
                            style: TextStyle(
                              color: _mensaje!.contains('✅')
                                  ? Colors.green.shade700
                                  : Colors.red.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: _isLoading ? null : _enviarSolicitud,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RipleyColors.purple,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Enviar Solicitud',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}