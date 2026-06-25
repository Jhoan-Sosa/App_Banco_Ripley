import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import '../widgets/logo_ripley.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _progressController;

  @override
  void initState() {
    super.initState();

    // Controlador de rotación del logo (gira continuamente)
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    // Controlador de progreso (0% -> 100%)
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    // Cuando la animación de progreso termina, navega a la siguiente pantalla
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _navegarSiguiente();
      }
    });

    // Iniciar la animación de progreso
    _progressController.forward();
  }

  void _navegarSiguiente() {
    if (!mounted) return;

    final authState = context.read<LoginViewModel>();

    if (authState.isAuthenticated) {
      // Si ya está autenticado, va al home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      // Si no, va al login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF4F2D7F),
              const Color(0xFF6B3FA0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo girando dentro del anillo de progreso
              AnimatedBuilder(
                animation: Listenable.merge([_rotationController, _progressController]),
                builder: (context, _) {
                  return SizedBox(
                    width: 150,
                    height: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Anillo de progreso
                        SizedBox(
                          width: 150,
                          height: 150,
                          child: CircularProgressIndicator(
                            value: _progressController.value,
                            strokeWidth: 5,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFFE4606D), // Rosa Ripley
                            ),
                          ),
                        ),
                        // Logo girando
                        Transform.rotate(
                          angle: _rotationController.value * 6.28318, // 2*pi
                          child: const LogoRipley(size: 90),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              const Text(
                'Banco Ripley',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tu banca móvil 100% digital',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              // Porcentaje de carga
              AnimatedBuilder(
                animation: _progressController,
                builder: (context, _) {
                  return Text(
                    '${(_progressController.value * 100).toInt()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
              const SizedBox(height: 6),
              const Text(
                'Cargando...',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}