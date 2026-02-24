import '../../domain/models/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/errors/failures.dart';

/// Implementación mock del repositorio de autenticación
/// 
/// Simula las operaciones de autenticación con datos en memoria.
class AuthRepositoryMock implements AuthRepository {
  final List<User> _users = [];
  User? _currentUser;

  AuthRepositoryMock() {
    // Crear usuarios de ejemplo
    _initializeMockUsers();
  }

  void _initializeMockUsers() {
    _users.addAll([
      User(
        id: '1',
        name: 'Juan Pérez',
        email: 'citizen@ecoone.com',
        phone: '1234567890',
        role: UserRole.citizen,
        referralCode: 'REF001',
        registrationDate: DateTime.now().subtract(const Duration(days: 30)),
        status: UserStatus.active,
      ),
      User(
        id: '2',
        name: 'María Operadora',
        email: 'operator@ecoone.com',
        phone: '0987654321',
        role: UserRole.operator,
        registrationDate: DateTime.now().subtract(const Duration(days: 60)),
        status: UserStatus.active,
      ),
      User(
        id: '3',
        name: 'Admin EcoOne',
        email: 'admin@ecoone.com',
        phone: '5555555555',
        role: UserRole.admin,
        registrationDate: DateTime.now().subtract(const Duration(days: 365)),
        status: UserStatus.active,
      ),
      User(
        id: '4',
        name: 'Comercio Verde',
        email: 'commerce@ecoone.com',
        phone: '1111111111',
        role: UserRole.commerce,
        registrationDate: DateTime.now().subtract(const Duration(days: 90)),
        status: UserStatus.active,
      ),
    ]);
  }

  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simular latencia

    final user = _users.firstWhere(
      (u) => u.email == email,
      orElse: () => throw const AuthFailure('Usuario no encontrado'),
    );

    // Simular validación de contraseña (en producción sería real)
    if (password != 'password123') {
      throw const AuthFailure('Contraseña incorrecta');
    }

    _currentUser = user;
    return user;
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required UserRole role,
    String? referredBy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    // Verificar si el email ya existe
    if (_users.any((u) => u.email == email)) {
      throw const AuthFailure('El email ya está registrado');
    }

    // Generar código de referido único
    final referralCode = 'REF${_users.length + 1000}';

    final newUser = User(
      id: (_users.length + 1).toString(),
      name: name,
      email: email,
      phone: phone,
      role: role,
      referralCode: referralCode,
      referredBy: referredBy,
      registrationDate: DateTime.now(),
      status: UserStatus.active,
    );

    _users.add(newUser);
    _currentUser = newUser;
    return newUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }

  @override
  Future<User?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentUser;
  }

  @override
  Future<bool> isAuthenticated() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentUser != null;
  }
}

