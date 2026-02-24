import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/select_role_screen.dart';
import '../../features/citizen/presentation/screens/citizen_home_screen.dart';
import '../../features/operator/presentation/screens/operator_home_screen.dart';
import '../../features/admin/presentation/screens/admin_home_screen.dart';
import '../../features/commerce/presentation/screens/commerce_home_screen.dart';
import '../../features/auth/presentation/screens/profile_screen.dart';
import '../../features/chat/presentation/screens/ecochat_screen.dart';
import '../../features/qr/presentation/screens/qr_scanner_screen.dart';
import '../../features/referrals/presentation/screens/referrals_screen.dart';
import '../../features/redemptions/presentation/screens/redemptions_screen.dart';
import '../../features/wallet/presentation/screens/wallet_screen.dart';
import '../../features/recycling/presentation/screens/recycling_history_screen.dart';
import '../../features/centers/presentation/screens/centers_map_screen.dart';
import '../../features/operator/presentation/screens/delivery_registration_screen.dart';
import '../../features/operator/presentation/screens/qr_generator_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';

/// Configuración del router de la aplicación
class AppRouter {
  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // Rutas de autenticación
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Onboarding (próximamente)')),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectRole,
        builder: (context, state) => const SelectRoleScreen(),
      ),

      // Rutas de home por rol
      GoRoute(
        path: AppRoutes.homeCitizen,
        builder: (context, state) => const CitizenHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeOperator,
        builder: (context, state) => const OperatorHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeAdmin,
        builder: (context, state) => const AdminHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeCommerce,
        builder: (context, state) => const CommerceHomeScreen(),
      ),

      // Rutas adicionales
      GoRoute(
        path: AppRoutes.wallet,
        builder: (context, state) => const WalletScreen(),
      ),
      GoRoute(
        path: AppRoutes.recyclingHistory,
        builder: (context, state) => const RecyclingHistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.qrScanner,
        builder: (context, state) => const QrScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.centersMap,
        builder: (context, state) => const CentersMapScreen(),
      ),
      GoRoute(
        path: AppRoutes.referrals,
        builder: (context, state) => const ReferralsScreen(),
      ),
      GoRoute(
        path: AppRoutes.redemptions,
        builder: (context, state) => const RedemptionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.ecoChat,
        builder: (context, state) => const EcoChatScreen(),
      ),

      // Rutas de operador
      GoRoute(
        path: AppRoutes.operatorDelivery,
        builder: (context, state) => const DeliveryRegistrationScreen(),
      ),
      GoRoute(
        path: AppRoutes.operatorQrGenerator,
        builder: (context, state) {
          final code = state.uri.queryParameters['code'] ?? 'QR123456';
          return QrGeneratorScreen(qrCode: code);
        },
      ),

      // Rutas de administrador
      GoRoute(
        path: AppRoutes.adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Error: ${state.error}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.splash),
              child: const Text('Volver al inicio'),
            ),
          ],
        ),
      ),
    ),
  );
}

