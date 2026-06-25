import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'views/splash_screen.dart'; // ✅ IMPORTAR SPLASH
import 'views/login_screen.dart';
import 'views/home_screen.dart';
import 'views/solicitud_screen.dart';
import 'viewmodels/login_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';

void main() {
  runApp(const BancoRipleyApp());
}

class BancoRipleyApp extends StatelessWidget {
  const BancoRipleyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
      ],
      child: MaterialApp(
        title: 'Banco Ripley Perú',
        debugShowCheckedModeBanner: false,
        theme: RipleyTheme.lightTheme(),
        initialRoute: '/splash', // ✅ RUTA INICIAL = SPLASH
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const HomeScreen(),
          '/solicitud': (context) => const SolicitudScreen(),
        },
      ),
    );
  }
}