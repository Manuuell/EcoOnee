import 'package:equatable/equatable.dart';

/// Modelo de usuario del dominio
/// 
/// Representa un usuario en el sistema EcoOne con todos sus datos básicos.
class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String? referralCode;
  final String? referredBy;
  final DateTime registrationDate;
  final UserStatus status;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.referralCode,
    this.referredBy,
    required this.registrationDate,
    required this.status,
  });

  /// Crea una copia del usuario con campos modificados
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    UserRole? role,
    String? referralCode,
    String? referredBy,
    DateTime? registrationDate,
    UserStatus? status,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      referralCode: referralCode ?? this.referralCode,
      referredBy: referredBy ?? this.referredBy,
      registrationDate: registrationDate ?? this.registrationDate,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        role,
        referralCode,
        referredBy,
        registrationDate,
        status,
      ];
}

/// Roles de usuario en el sistema
enum UserRole {
  citizen,
  operator,
  admin,
  commerce,
}

/// Estado del usuario
enum UserStatus {
  active,
  inactive,
  suspended,
}


