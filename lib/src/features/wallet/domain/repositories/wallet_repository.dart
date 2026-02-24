import '../models/wallet.dart';
import '../models/eco_coin_movement.dart';

/// Repositorio de billetera
/// 
/// Define las operaciones relacionadas con la billetera de EcoCoins.
abstract class WalletRepository {
  /// Obtiene la billetera de un usuario
  Future<Wallet> getWalletByUserId(String userId);

  /// Obtiene los movimientos de una billetera
  Future<List<EcoCoinMovement>> getMovementsByWalletId(
    String walletId, {
    int? limit,
  });

  /// Agrega un movimiento a la billetera
  Future<EcoCoinMovement> addMovement(EcoCoinMovement movement);

  /// Actualiza el saldo de una billetera
  Future<Wallet> updateBalance(String walletId, double newBalance);
}

