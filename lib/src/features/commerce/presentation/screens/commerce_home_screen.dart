import 'package:flutter/material.dart';

/// Pantalla principal del comercio
class CommerceHomeScreen extends StatelessWidget {
  const CommerceHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comercio Aliado'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _SectionCard(
            title: 'Canjes Realizados',
            icon: Icons.shopping_cart_outlined,
            description: 'Ver canjes de EcoCoins en tu comercio',
            onTap: () {
              // TODO: Navegar a canjes
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Métricas de Impacto',
            icon: Icons.analytics_outlined,
            description: 'Ver estadísticas de canjes',
            onTap: () {
              // TODO: Navegar a métricas
            },
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Mi Perfil',
            icon: Icons.store_outlined,
            description: 'Gestionar información del comercio',
            onTap: () {
              // TODO: Navegar a perfil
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
  final String description;
  final VoidCallback onTap;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

