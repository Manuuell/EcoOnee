import 'package:equatable/equatable.dart';

/// Modelo de referido
/// 
/// Representa una relación de referido entre dos usuarios.
class Referral extends Equatable {
  final String id;
  final String referrerId; // Usuario que refirió
  final String referredId; // Usuario referido
  final DateTime registrationDate;
  final double ecoCoinsAwarded;

  const Referral({
    required this.id,
    required this.referrerId,
    required this.referredId,
    required this.registrationDate,
    required this.ecoCoinsAwarded,
  });

  @override
  List<Object?> get props => [
        id,
        referrerId,
        referredId,
        registrationDate,
        ecoCoinsAwarded,
      ];
}


