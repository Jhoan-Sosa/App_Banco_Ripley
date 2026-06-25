import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';
import '../viewmodels/login_viewmodel.dart';
import '../theme/app_theme.dart';
import 'solicitud_screen.dart';
import 'notificaciones_screen.dart';
import 'perfil_screen.dart';
import 'ahorros_screen.dart';
import 'creditos_screen.dart';
import 'pagos_screen.dart';
import '../widgets/logo_ripley.dart';
import '../widgets/credit_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().cargarDatosCliente();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    if (viewModel.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: RipleyColors.grayLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: RipleyColors.white,
        foregroundColor: RipleyColors.black,
        title: Row(
          children: [
            const LogoRipley(size: 36),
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificacionesScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: RipleyColors.purple),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PerfilScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header de bienvenida con Tarjeta de Crédito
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
                  const SizedBox(height: 16),

                  // ✅ Tarjeta de Crédito
                  CreditCard(
                    nombreUsuario: viewModel.nombreUsuario,
                    saldoDisponible: viewModel.saldoTotal,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ✅ ACCIONES RÁPIDAS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickAction(
                    Icons.qr_code_scanner,
                    'Pagar QR',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PagosScreen(),
                        ),
                      );
                    },
                  ),
                  _buildQuickAction(
                    Icons.swap_horiz,
                    'Transferir',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PagosScreen(),
                        ),
                      );
                    },
                  ),
                  _buildQuickAction(
                    Icons.receipt,
                    'Pagar servicio',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PagosScreen(),
                        ),
                      );
                    },
                  ),
                  _buildQuickAction(
                    Icons.assignment_add,
                    'Solicitar\nCrédito',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SolicitudScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ✅ SECCIÓN MIS PRODUCTOS (SIN "Ver todos")
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Mis Productos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: RipleyColors.black,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tarjetas de productos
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

            // ✅ ÚLTIMOS MOVIMIENTOS CON "VER HISTORIAL COMPLETO"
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
                    onPressed: () {
                      _mostrarHistorialCompleto(context, viewModel.movimientos);
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: RipleyColors.purple,
                    ),
                    child: const Text('Ver historial completo'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Lista de movimientos (últimos 3)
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
          currentIndex: _selectedIndex,
          selectedItemColor: RipleyColors.purple,
          unselectedItemColor: RipleyColors.gray,
          backgroundColor: RipleyColors.white,
          elevation: 0,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
            switch (index) {
              case 0:
                // Ya estamos en Home
                break;
              case 1:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AhorrosScreen()),
                );
                break;
              case 2:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreditosScreen()),
                );
                break;
              case 3:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PagosScreen()),
                );
                break;
              case 4:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PerfilScreen()),
                );
                break;
            }
          },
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

  // ✅ Mostrar historial completo
  void _mostrarHistorialCompleto(BuildContext context, List<Map<String, dynamic>> movimientos) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Historial Completo',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4F2D7F),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: movimientos.length,
                    itemBuilder: (context, index) {
                      return _buildTransactionItem(movimientos[index]);
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildQuickAction(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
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
            textAlign: TextAlign.center,
          ),
        ],
      ),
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

  // ✅ Movimiento con colores verde/rojo
  Widget _buildTransactionItem(Map<String, dynamic> movimiento) {
    final isIngreso = movimiento['tipo'] == 'ingreso';
    final color = isIngreso ? Colors.green : Colors.red;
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