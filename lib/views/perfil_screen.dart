import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../viewmodels/login_viewmodel.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginVM = context.watch<LoginViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Configuración
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Foto de perfil
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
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
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        loginVM.dni?.substring(0, 2) ?? 'U',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: RipleyColors.purple,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              loginVM.dni ?? 'Usuario',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: RipleyColors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Cliente Banco Ripley',
              style: TextStyle(
                fontSize: 14,
                color: RipleyColors.gray,
              ),
            ),
            const SizedBox(height: 24),

            // Datos del usuario
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildPerfilItem(
                      Icons.person_outline,
                      'DNI',
                      loginVM.dni ?? 'No disponible',
                    ),
                    _buildDivider(),
                    _buildPerfilItem(
                      Icons.phone_outlined,
                      'Teléfono',
                      '940532235',
                    ),
                    _buildDivider(),
                    _buildPerfilItem(
                      Icons.email_outlined,
                      'Correo',
                      'usuario@ripley.pe',
                    ),
                    _buildDivider(),
                    _buildPerfilItem(
                      Icons.calendar_today,
                      'Miembro desde',
                      'Junio 2026',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Acciones del perfil
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildActionItem(
                    Icons.credit_card,
                    'Mis tarjetas',
                    'Gestiona tus tarjetas de crédito',
                    () {},
                  ),
                  _buildDivider(),
                  _buildActionItem(
                    Icons.security,
                    'Seguridad',
                    'Cambiar contraseña, autenticación',
                    () {},
                  ),
                  _buildDivider(),
                  _buildActionItem(
                    Icons.help_outline,
                    'Ayuda y soporte',
                    'Preguntas frecuentes, contacto',
                    () {},
                  ),
                  _buildDivider(),
                  _buildActionItem(
                    Icons.logout,
                    'Cerrar sesión',
                    'Salir de tu cuenta',
                    () {
                      context.read<LoginViewModel>().logout();
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    color: Colors.red,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPerfilItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: RipleyColors.purple, size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: RipleyColors.gray,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: RipleyColors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey.shade200,
      height: 1,
    );
  }

  Widget _buildActionItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? RipleyColors.purple),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: color ?? RipleyColors.black,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: RipleyColors.gray,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: RipleyColors.gray),
      onTap: onTap,
    );
  }
}