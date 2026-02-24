/// Rutas de la aplicación EcoOne
/// 
/// Define todas las rutas de navegación de la aplicación
/// siguiendo un patrón declarativo y mantenible.
class AppRoutes {
  // Rutas de autenticación
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String selectRole = '/select-role';

  // Rutas de home por rol
  static const String homeCitizen = '/home/citizen';
  static const String homeOperator = '/home/operator';
  static const String homeAdmin = '/home/admin';
  static const String homeCommerce = '/home/commerce';

  // Rutas de ciudadano
  static const String wallet = '/wallet';
  static const String recyclingHistory = '/recycling/history';
  static const String recyclingDetail = '/recycling/detail';
  static const String qrScanner = '/qr/scanner';
  static const String centersMap = '/centers/map';
  static const String centersList = '/centers/list';
  static const String referrals = '/referrals';
  static const String redemptions = '/redemptions';
  static const String profile = '/profile';
  static const String ecoChat = '/chat';

  // Rutas de operador
  static const String operatorDelivery = '/operator/delivery';
  static const String operatorQrGenerator = '/operator/qr-generator';
  static const String operatorInventory = '/operator/inventory';
  static const String operatorReport = '/operator/report';

  // Rutas de administrador
  static const String adminDashboard = '/admin/dashboard';
  static const String adminUsers = '/admin/users';
  static const String adminCenters = '/admin/centers';
  static const String adminMaterials = '/admin/materials';
  static const String adminCommerces = '/admin/commerces';
  static const String adminEcoCoinsConfig = '/admin/ecocoins-config';

  // Rutas de comercio
  static const String commerceRedemptions = '/commerce/redemptions';
  static const String commerceMetrics = '/commerce/metrics';
  static const String commerceProfile = '/commerce/profile';
}

