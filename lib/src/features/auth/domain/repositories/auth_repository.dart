import '../models/user.dart';

/// Repositorio de autenticación
/// 
/// Define las operaciones de autenticación del sistema.
abstract class AuthRepository {
  /// Inicia sesión con email y contraseña
  Future<User> login(String email, String password);

  /// Registra un nuevo usuario
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required UserRole role,
    String? referredBy,
  });

  /// Cierra sesión
  Future<void> logout();

  /// Obtiene el usuario actual autenticado
  Future<User?> getCurrentUser();

  /// Verifica si hay una sesión activa
  Future<bool> isAuthenticated();
}

