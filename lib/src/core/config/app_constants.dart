/// Constantes de la aplicación EcoOne
class AppConstants {
  // Nombres de la aplicación
  static const String appName = 'EcoOne';
  static const String appVersion = '1.0.0';

  // Configuración de EcoCoins
  static const double ecoCoinsPerRegistration = 50.0;
  static const double ecoCoinsPerReferral = 25.0;

  // Configuración de API (para futura implementación)
  static const String baseUrl = 'https://api.ecoone.com';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Configuración de almacenamiento local
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String userRoleKey = 'user_role';

  // Estados de entrega
  static const String deliveryStatusPending = 'pending';
  static const String deliveryStatusCompleted = 'completed';
  static const String deliveryStatusCancelled = 'cancelled';

  // Tipos de movimiento de EcoCoins
  static const String movementTypeRegistration = 'registration';
  static const String movementTypeReferral = 'referral';
  static const String movementTypeRecycling = 'recycling';
  static const String movementTypeRedemption = 'redemption';
}


