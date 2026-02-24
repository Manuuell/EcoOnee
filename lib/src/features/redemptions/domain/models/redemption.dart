import 'package:equatable/equatable.dart';

/// Modelo de canje de EcoCoins
/// 
/// Representa un canje realizado por un usuario
/// en un comercio aliado.
class Redemption extends Equatable {
  final String id;
  final String userId;
  final String commerceId;
  final double ecoCoinsUsed;
  final String benefitDescription;
  final DateTime date;

  const Redemption({
    required this.id,
    required this.userId,
    required this.commerceId,
    required this.ecoCoinsUsed,
    required this.benefitDescription,
    required this.date,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        commerceId,
        ecoCoinsUsed,
        benefitDescription,
        date,
      ];
}


