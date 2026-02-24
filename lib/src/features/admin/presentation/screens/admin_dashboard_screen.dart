import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/utils/formatters.dart';

/// Dashboard principal del administrador con métricas
class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // En producción, estos datos vendrían de providers
    final metrics = _MockMetrics();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Administrador'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // TODO: Refrescar métricas
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cards de métricas principales
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      title: 'Usuarios Activos',
                      value: metrics.activeUsers.toString(),
                      icon: Icons.people,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricCard(
                      title: 'Toneladas Recicladas',
                      value: '${metrics.tonsRecycled.toStringAsFixed(1)} t',
                      icon: Icons.recycling,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      title: 'EcoCoins Emitidas',
                      value: Formatters.formatEcoCoins(metrics.ecoCoinsEmitted.toDouble()),
                      icon: Icons.account_balance_wallet,
                      color: AppTheme.accentColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricCard(
                      title: 'Canjes Realizados',
                      value: metrics.redemptions.toString(),
                      icon: Icons.card_giftcard,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Actividad Reciente',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              // Lista de actividad reciente
              Card(
                child: Column(
                  children: [
                    _ActivityItem(
                      icon: Icons.person_add,
                      title: 'Nuevo usuario registrado',
                      subtitle: 'Hace 5 minutos',
                      color: Colors.blue,
                    ),
                    const Divider(),
                    _ActivityItem(
                      icon: Icons.recycling,
                      title: 'Entrega registrada',
                      subtitle: 'Hace 15 minutos',
                      color: Colors.green,
                    ),
                    const Divider(),
                    _ActivityItem(
                      icon: Icons.card_giftcard,
                      title: 'Canje realizado',
                      subtitle: 'Hace 1 hora',
                      color: Colors.orange,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class _MockMetrics {
  final int activeUsers = 1250;
  final double tonsRecycled = 45.8;
  final int ecoCoinsEmitted = 125000;
  final int redemptions = 342;
}

