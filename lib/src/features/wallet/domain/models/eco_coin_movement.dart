import 'package:equatable/equatable.dart';

/// Modelo de movimiento de EcoCoins
/// 
/// Representa un movimiento (crédito o débito) en la billetera
/// de un usuario.
class EcoCoinMovement extends Equatable {
  final String id;
  final String walletId;
  final MovementType type;
  final double amount;
  final String description;
  final DateTime date;

  const EcoCoinMovement({
    required this.id,
    required this.walletId,
    required this.type,
    required this.amount,
    required this.description,
    required this.date,
  });

  /// Indica si el movimiento es un crédito (positivo)
  bool get isCredit => amount > 0;

  @override
  List<Object?> get props => [id, walletId, type, amount, description, date];
}

/// Tipo de movimiento de EcoCoins
enum MovementType {
  registration,
  referral,
  recycling,
  redemption,
}

