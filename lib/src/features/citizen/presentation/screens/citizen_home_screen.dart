import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

/// Pantalla principal del ciudadano
/// 
/// Por ahora muestra el dashboard como pantalla principal.
/// La navegación se realiza a través del drawer lateral.
class CitizenHomeScreen extends StatelessWidget {
  const CitizenHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DashboardScreen();
  }
}

