import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../config/app_routes.dart';
import '../config/app_theme.dart';
import '../../features/auth/application/providers/auth_provider.dart';
import '../../features/wallet/application/providers/wallet_provider.dart';

/// Drawer lateral de navegación de EcoOne
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletAsync = ref.watch(walletProvider);

    return Drawer(
      child: Container(
        color: AppTheme.sidebarBackground,
        child: SafeArea(
          child: Column(
            children: [
              // Header con logo
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.recycling,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EcoOne',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Recicla & Gana',
                            style: TextStyle(
                              color: AppTheme.secondaryColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(color: Colors.white24, height: 1),
              
              // Menú de navegación
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    _DrawerItem(
                      icon: Icons.dashboard_outlined,
                      title: 'Dashboard',
                      isSelected: true,
                      onTap: () {
                        Navigator.pop(context);
                        context.go(AppRoutes.homeCitizen);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.recycling_outlined,
                      title: 'Centros de Reciclaje',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.centersMap);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.qr_code_scanner,
                      title: 'Escanear QR',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.qrScanner);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Mis EcoCoins',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.wallet);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.card_giftcard,
                      title: 'Canjes',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.redemptions);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.people_outline,
                      title: 'Referidos',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.referrals);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.bar_chart_outlined,
                      title: 'Estadísticas',
                      onTap: () {
                        Navigator.pop(context);
                        // Por ahora volver al dashboard (donde están las estadísticas)
                        context.go(AppRoutes.homeCitizen);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.smart_toy_outlined,
                      title: 'EcoChat',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.ecoChat);
                      },
                    ),
                    _DrawerItem(
                      icon: Icons.person_outline,
                      title: 'Mi Perfil',
                      onTap: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.profile);
                      },
                    ),
                  ],
                ),
              ),

              // Card de Impacto Total
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryDark,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Impacto Total',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      walletAsync.when(
                        data: (wallet) {
                          // Calcular kg aproximados basado en EcoCoins (ejemplo: 1 EcoCoin = 0.1 kg)
                          final kgRecycled = (wallet.currentBalance / 10).toStringAsFixed(1);
                          return Text(
                            '$kgRecycled kg',
                            style: const TextStyle(
                              color: AppTheme.secondaryColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                        loading: () => const Text(
                          '0.0 kg',
                          style: TextStyle(
                            color: AppTheme.secondaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        error: (_, __) => const Text(
                          '0.0 kg',
                          style: TextStyle(
                            color: AppTheme.secondaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Residuos reciclados',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryDark : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

