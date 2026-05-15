import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: RipleyColors.grayLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: RipleyColors.white,
        foregroundColor: RipleyColors.black,
        title: Row(
          children: [
            // Logo oficial Banco Ripley
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [RipleyColors.purple, RipleyColors.purpleLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: RipleyColors.purple.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'R',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Banco Ripley',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: RipleyColors.purple),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: RipleyColors.purple),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header de bienvenida
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [RipleyColors.purple, RipleyColors.purpleDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '¡Buenos días!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            viewModel.nombreUsuario,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      // Puntos Ripley
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: RipleyColors.gold,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.white, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${viewModel.puntosRipley} pts',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Tarjeta de saldo principal
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Saldo Total Disponible',
                          style: TextStyle(
                            color: RipleyColors.grayDark,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          viewModel.saldoFormateado,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: RipleyColors.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _buildSaldoItem(
                              Icons.trending_up,
                              'Ingresos',
                              viewModel.ingresosFormateado,
                              RipleyColors.success,
                            ),
                            const SizedBox(width: 24),
                            _buildSaldoItem(
                              Icons.trending_down,
                              'Gastos',
                              viewModel.gastosFormateado,
                              RipleyColors.error,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Acciones rápidas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickAction(Icons.qr_code_scanner, 'Pagar QR'),
                  _buildQuickAction(Icons.swap_horiz, 'Transferir'),
                  _buildQuickAction(Icons.receipt, 'Pagar servicio'),
                  _buildQuickAction(Icons.phone_android, 'Recargar'),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Sección Mis Productos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mis Productos',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: RipleyColors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: RipleyColors.purple,
                    ),
                    child: const Text('Ver todos'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Tarjetas de productos (desplazamiento horizontal)
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildProductCard(
                    icon: Icons.credit_card,
                    title: 'Tarjeta de Crédito',
                    subtitle: 'Disponible',
                    amount: 'S/ 32,000.00',
                    color: RipleyColors.purple,
                  ),
                  const SizedBox(width: 12),
                  _buildProductCard(
                    icon: Icons.savings,
                    title: 'Cuenta de Ahorros',
                    subtitle: 'Saldo',
                    amount: 'S/ 12,500.00',
                    color: RipleyColors.purpleLight,
                  ),
                  const SizedBox(width: 12),
                  _buildProductCard(
                    icon: Icons.account_balance,
                    title: 'Cuenta Corriente',
                    subtitle: 'Saldo',
                    amount: 'S/ 2,750.00',
                    color: RipleyColors.purpleDark,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Ofertas destacadas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ofertas para ti',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: RipleyColors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: RipleyColors.purple,
                    ),
                    child: const Text('Ver más'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Carrusel de ofertas
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildOfferCard(
                    icon: Icons.local_taxi,
                    title: 'Taxis y Delivery',
                    description: 'Hasta \$50 de descuento',
                    backgroundColor: RipleyColors.purple.withOpacity(0.1),
                    iconColor: RipleyColors.purple,
                  ),
                  const SizedBox(width: 12),
                  _buildOfferCard(
                    icon: Icons.shopping_bag,
                    title: 'Tiendas Ripley',
                    description: '25% de descuento',
                    backgroundColor: RipleyColors.gold.withOpacity(0.15),
                    iconColor: RipleyColors.gold,
                  ),
                  const SizedBox(width: 12),
                  _buildOfferCard(
                    icon: Icons.restaurant,
                    title: 'Restaurantes',
                    description: '2x1 en comidas',
                    backgroundColor: RipleyColors.purpleLight.withOpacity(0.1),
                    iconColor: RipleyColors.purpleLight,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Últimos movimientos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Últimos Movimientos',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: RipleyColors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: RipleyColors.purple,
                    ),
                    child: const Text('Ver historial'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Lista de movimientos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: viewModel.ultimosMovimientos.map((mov) => _buildTransactionItem(mov)).toList(),
              ),
            ),
            
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: 0,
          selectedItemColor: RipleyColors.purple,
          unselectedItemColor: RipleyColors.gray,
          backgroundColor: RipleyColors.white,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.savings), label: 'Ahorros'),
            BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Créditos'),
            BottomNavigationBarItem(icon: Icon(Icons.payments), label: 'Pagos'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          ],
        ),
      ),
    );
  }

  Widget _buildSaldoItem(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: RipleyColors.gray)),
            Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [RipleyColors.purple, RipleyColors.purpleLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: RipleyColors.purple.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: RipleyColors.grayDark),
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required Color color,
  }) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: RipleyColors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: RipleyColors.gray),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: RipleyColors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferCard({
    required IconData icon,
    required String title,
    required String description,
    required Color backgroundColor,
    required Color iconColor,
  }) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: RipleyColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 11, color: RipleyColors.grayDark),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(Map<String, dynamic> movimiento) {
    final isIngreso = movimiento['tipo'] == 'ingreso';
    final color = isIngreso ? RipleyColors.success : RipleyColors.purple;
    final signo = isIngreso ? '+' : '-';
    final icon = isIngreso ? Icons.arrow_downward : Icons.arrow_upward;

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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movimiento['descripcion'],
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      color: RipleyColors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movimiento['fecha'],
                    style: const TextStyle(fontSize: 11, color: RipleyColors.gray),
                  ),
                ],
              ),
            ],
          ),
          Text(
            '$signo S/ ${movimiento['monto'].toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}