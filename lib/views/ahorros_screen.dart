import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../viewmodels/home_viewmodel.dart';

class AhorrosScreen extends StatefulWidget {
  const AhorrosScreen({super.key});

  @override
  State<AhorrosScreen> createState() => _AhorrosScreenState();
}

class _AhorrosScreenState extends State<AhorrosScreen> {
  bool _mostrarSaldo = true;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Ahorros'),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Resumen de ahorros
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Saldo Total en Ahorros',
                          style: TextStyle(
                            fontSize: 14,
                            color: RipleyColors.grayDark,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            _mostrarSaldo ? Icons.visibility_off : Icons.visibility,
                            color: RipleyColors.purple,
                          ),
                          onPressed: () {
                            setState(() {
                              _mostrarSaldo = !_mostrarSaldo;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _mostrarSaldo
                          ? 'S/ ${viewModel.saldoTotal.toStringAsFixed(2)}'
                          : 'S/ ••••••••',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: RipleyColors.black,
                      ),
                    ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        _buildInfoItem(
                          'Tasa de interés',
                          '3.5%',
                          Icons.trending_up,
                          Colors.green,
                        ),
                        _buildInfoItem(
                          'Rendimiento anual',
                          'S/ 532.00',
                          Icons.attach_money,
                          RipleyColors.purple,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Acciones
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.arrow_upward,
                    label: 'Depositar',
                    color: Colors.green,
                    onTap: () {
                      _mostrarDialogoDeposito(context);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.arrow_downward,
                    label: 'Retirar',
                    color: Colors.red,
                    onTap: () {
                      _mostrarDialogoRetiro(context);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Historial de transacciones
            const Text(
              'Historial de Transacciones',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
            const SizedBox(height: 12),

            _buildTransaccionItem(
              'Depósito',
              'S/ 1,200.00',
              '15/06/2026',
              Colors.green,
              Icons.arrow_upward,
            ),
            _buildTransaccionItem(
              'Retiro',
              'S/ 500.00',
              '12/06/2026',
              Colors.red,
              Icons.arrow_downward,
            ),
            _buildTransaccionItem(
              'Interés ganado',
              'S/ 45.00',
              '01/06/2026',
              Colors.green,
              Icons.trending_up,
            ),
            _buildTransaccionItem(
              'Depósito',
              'S/ 2,000.00',
              '28/05/2026',
              Colors.green,
              Icons.arrow_upward,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: RipleyColors.gray,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: RipleyColors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildTransaccionItem(
    String descripcion,
    String monto,
    String fecha,
    Color color,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  descripcion,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: RipleyColors.black,
                  ),
                ),
                Text(
                  fecha,
                  style: const TextStyle(
                    fontSize: 11,
                    color: RipleyColors.gray,
                  ),
                ),
              ],
            ),
          ),
          Text(
            monto,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoDeposito(BuildContext context) {
    final montoController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Depositar a Ahorros'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ingresa el monto a depositar',
              style: TextStyle(fontSize: 14, color: RipleyColors.grayDark),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'S/ 0.00',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.attach_money),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Depósito realizado con éxito'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Depositar'),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoRetiro(BuildContext context) {
    final montoController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Retirar de Ahorros'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ingresa el monto a retirar',
              style: TextStyle(fontSize: 14, color: RipleyColors.grayDark),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'S/ 0.00',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.attach_money),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Retiro realizado con éxito'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Retirar'),
          ),
        ],
      ),
    );
  }
}