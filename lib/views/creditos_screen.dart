import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../viewmodels/home_viewmodel.dart';

class CreditosScreen extends StatefulWidget {
  const CreditosScreen({super.key});

  @override
  State<CreditosScreen> createState() => _CreditosScreenState();
}

class _CreditosScreenState extends State<CreditosScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Créditos'),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Resumen de créditos
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Resumen de Créditos',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: RipleyColors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildResumenItem(
                          'Total adeudado',
                          'S/ 12,500.00',
                          Icons.money_off,
                          Colors.red,
                        ),
                        _buildResumenItem(
                          'Próxima cuota',
                          'S/ 450.00',
                          Icons.calendar_today,
                          RipleyColors.purple,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildResumenItem(
                          'Cuotas pagadas',
                          '18/24',
                          Icons.check_circle,
                          Colors.green,
                        ),
                        _buildResumenItem(
                          'Tasa promedio',
                          '36.5%',
                          Icons.percent,
                          RipleyColors.gold,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Lista de créditos activos
            const Text(
              'Créditos Activos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
            const SizedBox(height: 12),

            _buildCreditoCard(
              producto: 'Crédito Empresarial',
              monto: 'S/ 15,000.00',
              saldo: 'S/ 12,500.00',
              cuotas: '18/24',
              estado: 'Vigente',
              estadoColor: Colors.green,
            ),
            _buildCreditoCard(
              producto: 'Crédito de Consumo',
              monto: 'S/ 8,000.00',
              saldo: 'S/ 4,200.00',
              cuotas: '8/12',
              estado: 'Vigente',
              estadoColor: Colors.green,
            ),
            _buildCreditoCard(
              producto: 'Tarjeta de Crédito',
              monto: 'S/ 5,000.00',
              saldo: 'S/ 2,800.00',
              cuotas: '-',
              estado: 'Activa',
              estadoColor: Colors.green,
            ),

            const SizedBox(height: 16),

            // Botón para nueva solicitud
            ElevatedButton.icon(
              onPressed: () {
                // Navegar a solicitud
              },
              icon: const Icon(Icons.add),
              label: const Text('Solicitar nuevo crédito'),
              style: ElevatedButton.styleFrom(
                backgroundColor: RipleyColors.purple,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResumenItem(String label, String value, IconData icon, Color color) {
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

  Widget _buildCreditoCard({
    required String producto,
    required String monto,
    required String saldo,
    required String cuotas,
    required String estado,
    required Color estadoColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                producto,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: RipleyColors.black,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: estadoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: estadoColor),
                ),
                child: Text(
                  estado,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: estadoColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildDetalleItem('Monto', monto),
              ),
              Expanded(
                child: _buildDetalleItem('Saldo', saldo),
              ),
              if (cuotas != '-')
                Expanded(
                  child: _buildDetalleItem('Cuotas', cuotas),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetalleItem(String label, String value) {
    return Column(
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
    );
  }
}