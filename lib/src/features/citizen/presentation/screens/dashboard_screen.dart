import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_drawer.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/config/app_routes.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../redemptions/presentation/widgets/reward_card.dart';
import '../../../redemptions/presentation/widgets/achievement_card.dart';
import '../../../auth/application/providers/auth_provider.dart';
import '../../../recycling/application/providers/recycling_provider.dart';
import '../../../wallet/application/providers/wallet_provider.dart';

/// Pantalla de Dashboard principal del ciudadano
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            color: AppTheme.primaryColor,
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'E',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'EcoOne',
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          // Toggle de modo oscuro
          Consumer(
            builder: (context, ref, child) {
              final themeMode = ref.watch(themeModeProvider);
              return IconButton(
                icon: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                  color: AppTheme.primaryColor,
                ),
                onPressed: () {
                  ref.read(themeModeProvider.notifier).toggleTheme();
                },
                tooltip: themeMode == ThemeMode.dark
                    ? 'Modo claro'
                    : 'Modo oscuro',
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                color: AppTheme.primaryColor,
                onPressed: () {
                  // TODO: Navegar a notificaciones
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            color: AppTheme.primaryColor,
            onPressed: () {
              context.push(AppRoutes.profile);
            },
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            color: AppTheme.primaryColor,
            onPressed: () async {
              await ref.read(authStateProvider.notifier).logout();
              if (context.mounted) {
                context.go(AppRoutes.login);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de Recompensas/Canjes
            Text(
              'Recompensas Disponibles',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  RewardCard(
                    title: 'Descuento Tienda Eco',
                    description: '10% en tienda online sostenible',
                    ecoCoinsCost: 500,
                  ),
                  SizedBox(width: 12),
                  RewardCard(
                    title: 'Entrada Museo Natural',
                    description: 'Entrada gratuita al museo',
                    ecoCoinsCost: 1000,
                  ),
                  SizedBox(width: 12),
                  RewardCard(
                    title: 'Árbol Plantado',
                    description: 'Plantaremos un árbol en tu nombre',
                    ecoCoinsCost: 750,
                  ),
                  SizedBox(width: 12),
                  RewardCard(
                    title: 'Membresía Premium',
                    description: '1 mes acceso premium',
                    ecoCoinsCost: 1500,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Sección de Logros
            Text(
              'Logros Desbloqueados',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final historyAsync = ref.watch(recyclingHistoryProvider);
                
                return historyAsync.when(
                  data: (deliveries) {
                    // Calcular estadísticas reales
                    final totalWeight = deliveries.fold<double>(
                      0.0,
                      (sum, delivery) => sum + delivery.weightKg,
                    );
                    final totalDeliveries = deliveries.length;

                    // Determinar logros desbloqueados basados en datos reales
                    final achievements = [
                      AchievementCard(
                        title: 'Primeros Pasos',
                        description: 'Primera entrega realizada',
                        icon: Icons.eco,
                        iconColor: Colors.green,
                        isUnlocked: totalDeliveries >= 1,
                        progress: totalDeliveries >= 1 ? 1.0 : 0.0,
                      ),
                      AchievementCard(
                        title: 'Reciclador Activo',
                        description: '10 entregas completadas',
                        icon: Icons.recycling,
                        iconColor: Colors.blue,
                        isUnlocked: totalDeliveries >= 10,
                        progress: (totalDeliveries / 10).clamp(0.0, 1.0),
                      ),
                      AchievementCard(
                        title: 'Eco Enthusiast',
                        description: '50 kg reciclados',
                        icon: Icons.emoji_events,
                        iconColor: Colors.amber,
                        isUnlocked: totalWeight >= 50,
                        progress: (totalWeight / 50).clamp(0.0, 1.0),
                      ),
                      AchievementCard(
                        title: 'Green Guardian',
                        description: '250 kg reciclados',
                        icon: Icons.workspace_premium,
                        iconColor: Colors.purple,
                        isUnlocked: totalWeight >= 250,
                        progress: (totalWeight / 250).clamp(0.0, 1.0),
                      ),
                    ];

                    return GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.1,
                      children: achievements,
                    );
                  },
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (_, __) => const Text('Error al cargar logros'),
                );
              },
            ),
            
            const SizedBox(height: 32),
            
            // Sección de Estadísticas
            Text(
              'Estadísticas',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            // TODO: Agregar widgets de estadísticas
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Gráficos y estadísticas próximamente...'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

