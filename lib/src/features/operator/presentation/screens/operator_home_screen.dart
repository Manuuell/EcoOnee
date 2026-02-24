import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_routes.dart';

/// Pantalla principal del operador
class OperatorHomeScreen extends StatelessWidget {
  const OperatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Operador EcoOne'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _MenuCard(
            title: 'Registrar Entrega',
            icon: Icons.add_circle_outline,
            color: Colors.green,
            onTap: () {
              context.push(AppRoutes.operatorDelivery);
            },
          ),
          _MenuCard(
            title: 'Generar QR',
            icon: Icons.qr_code,
            color: Colors.blue,
            onTap: () {
              context.push('${AppRoutes.operatorQrGenerator}?code=QR${DateTime.now().millisecondsSinceEpoch}');
            },
          ),
          _MenuCard(
            title: 'Inventario',
            icon: Icons.inventory_2_outlined,
            color: Colors.orange,
            onTap: () {
              // TODO: Navegar a inventario
            },
          ),
          _MenuCard(
            title: 'Reporte Diario',
            icon: Icons.assessment_outlined,
            color: Colors.purple,
            onTap: () {
              // TODO: Navegar a reporte
            },
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

