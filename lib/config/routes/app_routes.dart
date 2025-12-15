import 'package:flutter/material.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/clients/clients_screen.dart';
import '../../presentation/screens/credits/credits_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String clients = '/clients';
  static const String credits = '/credits';

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomeScreen(),
      clients: (context) => const ClientsScreen(),
      credits: (context) => const CreditsScreen(),
    };
  }
}