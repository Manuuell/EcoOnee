import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_routes.dart';

/// Pantalla principal del administrador
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Administrador EcoOne'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _SectionCard(
            title: 'Dashboard',
            icon: Icons.dashboard_outlined,
            onTap: () {
              context.push(AppRoutes.adminDashboard);
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Gestión de Usuarios',
            icon: Icons.people_outlined,
            onTap: () {
              // TODO: Navegar a usuarios
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Gestión de Centros',
            icon: Icons.location_city_outlined,
            onTap: () {
              // TODO: Navegar a centros
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Gestión de Materiales',
            icon: Icons.category_outlined,
            onTap: () {
              // TODO: Navegar a materiales
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Gestión de Comercios',
            icon: Icons.store_outlined,
            onTap: () {
              // TODO: Navegar a comercios
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Configuración EcoCoins',
            icon: Icons.settings_outlined,
            onTap: () {
              // TODO: Navegar a configuración
            },
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(title),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
        ),
        onTap: onTap,
      ),
    );
  }
}

