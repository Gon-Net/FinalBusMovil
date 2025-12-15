import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/routes/app_routes.dart';
import 'config/theme/app_theme.dart';
import 'presentation/providers/client_provider.dart';
// import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/providers/credit_provider.dart';
import 'presentation/providers/typology_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ClientProvider()),
        ChangeNotifierProvider(create: (_) => CreditProvider()),
        ChangeNotifierProvider(create: (_) => TypologyProvider()),
      ],
      child: MaterialApp(
        title: 'FinanBus',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        // home: const SplashScreen(), // Pantalla de splash para login automático
        initialRoute: AppRoutes.home,
        routes: AppRoutes.routes,
      ),
    );
  }
}