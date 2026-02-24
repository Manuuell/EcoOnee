import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_routes.dart';
import '../../../../core/config/app_constants.dart';
import '../../application/providers/auth_provider.dart';
import '../../domain/models/user.dart';

/// Pantalla de splash
/// 
/// Muestra el logo de la aplicación y verifica el estado de autenticación.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2)); // Mostrar splash

    if (!mounted) return;

    // Esperar a que el estado de autenticación se inicialice
    final authState = ref.read(authStateProvider);
    
    // Si está cargando, esperar un poco más
    if (authState.isLoading) {
      await Future.delayed(const Duration(milliseconds: 500));
    }

    if (!mounted) return;

    final user = ref.read(currentUserProvider);

    if (user != null) {
      _navigateToHome(user.role);
    } else {
      if (mounted) {
        context.go(AppRoutes.login);
      }
    }
  }

  void _navigateToHome(UserRole role) {
    switch (role) {
      case UserRole.citizen:
        context.go(AppRoutes.homeCitizen);
        break;
      case UserRole.operator:
        context.go(AppRoutes.homeOperator);
        break;
      case UserRole.admin:
        context.go(AppRoutes.homeAdmin);
        break;
      case UserRole.commerce:
        context.go(AppRoutes.homeCommerce);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo placeholder
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.recycling,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

