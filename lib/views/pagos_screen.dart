import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PagosScreen extends StatefulWidget {
  const PagosScreen({super.key});

  @override
  State<PagosScreen> createState() => _PagosScreenState();
}

class _PagosScreenState extends State<PagosScreen> {
  final List<Map<String, dynamic>> _servicios = [
    {
      'nombre': 'Luz',
      'icono': Icons.lightbulb,
      'color': Colors.orange,
    },
    {
      'nombre': 'Agua',
      'icono': Icons.water_drop,
      'color': Colors.blue,
    },
    {
      'nombre': 'Teléfono',
      'icono': Icons.phone,
      'color': Colors.green,
    },
    {
      'nombre': 'Internet',
      'icono': Icons.wifi,
      'color': Colors.purple,
    },
    {
      'nombre': 'TV Cable',
      'icono': Icons.tv,
      'color': Colors.red,
    },
    {
      'nombre': 'Educación',
      'icono': Icons.school,
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagos'),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Saldo disponible para pagos
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Saldo Disponible para Pagos',
                      style: TextStyle(
                        fontSize: 14,
                        color: RipleyColors.grayDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'S/ 15,250.75',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: RipleyColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Límite de pago: S/ 5,000.00',
                      style: TextStyle(
                        fontSize: 12,
                        color: RipleyColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // QR y Transferencias
            Row(
              children: [
                Expanded(
                  child: _buildAccionPago(
                    icon: Icons.qr_code_scanner,
                    label: 'Pagar QR',
                    color: RipleyColors.purple,
                    onTap: () {
                      _mostrarDialogoPago(context, 'Pagar con QR');
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildAccionPago(
                    icon: Icons.swap_horiz,
                    label: 'Transferir',
                    color: Colors.blue,
                    onTap: () {
                      _mostrarDialogoPago(context, 'Transferencia');
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Servicios
            const Text(
              'Pagar Servicios',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemCount: _servicios.length,
              itemBuilder: (context, index) {
                final servicio = _servicios[index];
                return _buildServicioCard(
                  icon: servicio['icono'],
                  nombre: servicio['nombre'],
                  color: servicio['color'],
                  onTap: () {
                    _mostrarDialogoPago(context, 'Pagar ${servicio['nombre']}');
                  },
                );
              },
            ),

            const SizedBox(height: 24),

            // Últimos pagos
            const Text(
              'Últimos Pagos',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
            const SizedBox(height: 12),

            _buildUltimoPago(
              'Luz',
              'S/ 150.00',
              '15/06/2026',
              Colors.orange,
            ),
            _buildUltimoPago(
              'Agua',
              'S/ 85.00',
              '12/06/2026',
              Colors.blue,
            ),
            _buildUltimoPago(
              'Internet',
              'S/ 120.00',
              '10/06/2026',
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccionPago({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServicioCard({
    required IconData icon,
    required String nombre,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              nombre,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: RipleyColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUltimoPago(String servicio, String monto, String fecha, Color color) {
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
            child: Icon(Icons.receipt, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  servicio,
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

  void _mostrarDialogoPago(BuildContext context, String titulo) {
    final montoController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ingresa el monto a pagar',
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
                  content: Text('✅ Pago realizado con éxito'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Pagar'),
          ),
        ],
      ),
    );
  }
}