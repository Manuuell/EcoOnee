import 'package:equatable/equatable.dart';

/// Modelo de billetera de EcoCoins
/// 
/// Representa la billetera de un usuario con su saldo actual.
class Wallet extends Equatable {
  final String id;
  final String userId;
  final double currentBalance;
  final DateTime lastUpdate;

  const Wallet({
    required this.id,
    required this.userId,
    required this.currentBalance,
    required this.lastUpdate,
  });

  @override
  List<Object?> get props => [id, userId, currentBalance, lastUpdate];
}


