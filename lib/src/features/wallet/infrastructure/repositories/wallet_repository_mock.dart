import '../../domain/models/wallet.dart';
import '../../domain/models/eco_coin_movement.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../../../core/config/app_constants.dart';

/// Implementación mock del repositorio de billetera
class WalletRepositoryMock implements WalletRepository {
  final Map<String, Wallet> _wallets = {};
  final Map<String, List<EcoCoinMovement>> _movements = {};

  WalletRepositoryMock() {
    _initializeMockData();
  }

  void _initializeMockData() {
    // Crear billeteras de ejemplo
    final wallet1 = Wallet(
      id: 'wallet1',
      userId: '1',
      currentBalance: 250.0,
      lastUpdate: DateTime.now(),
    );
    _wallets['1'] = wallet1;

    // Crear movimientos de ejemplo
    _movements['wallet1'] = [
      EcoCoinMovement(
        id: 'mov1',
        walletId: 'wallet1',
        type: MovementType.registration,
        amount: AppConstants.ecoCoinsPerRegistration,
        description: 'Registro en EcoOne',
        date: DateTime.now().subtract(const Duration(days: 30)),
      ),
      EcoCoinMovement(
        id: 'mov2',
        walletId: 'wallet1',
        type: MovementType.recycling,
        amount: 150.0,
        description: 'Reciclaje: 5 kg de PET',
        date: DateTime.now().subtract(const Duration(days: 15)),
      ),
      EcoCoinMovement(
        id: 'mov3',
        walletId: 'wallet1',
        type: MovementType.recycling,
        amount: 100.0,
        description: 'Reciclaje: 3 kg de vidrio',
        date: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }

  @override
  Future<Wallet> getWalletByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (_wallets.containsKey(userId)) {
      return _wallets[userId]!;
    }

    // Crear billetera nueva si no existe
    final newWallet = Wallet(
      id: 'wallet$userId',
      userId: userId,
      currentBalance: 0.0,
      lastUpdate: DateTime.now(),
    );
    _wallets[userId] = newWallet;
    _movements[newWallet.id] = [];
    return newWallet;
  }

  @override
  Future<List<EcoCoinMovement>> getMovementsByWalletId(
    String walletId, {
    int? limit,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final movements = _movements[walletId] ?? [];
    movements.sort((a, b) => b.date.compareTo(a.date)); // Más recientes primero

    if (limit != null && limit > 0) {
      return movements.take(limit).toList();
    }
    return movements;
  }

  @override
  Future<EcoCoinMovement> addMovement(EcoCoinMovement movement) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final movements = _movements[movement.walletId] ?? [];
    movements.add(movement);
    _movements[movement.walletId] = movements;

    // Actualizar saldo de la billetera
    final wallet = _wallets.values.firstWhere(
      (w) => w.id == movement.walletId,
    );
    final newBalance = wallet.currentBalance + movement.amount;
    await updateBalance(movement.walletId, newBalance);

    return movement;
  }

  @override
  Future<Wallet> updateBalance(String walletId, double newBalance) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final wallet = _wallets.values.firstWhere(
      (w) => w.id == walletId,
    );

    final updatedWallet = Wallet(
      id: wallet.id,
      userId: wallet.userId,
      currentBalance: newBalance,
      lastUpdate: DateTime.now(),
    );

    _wallets[wallet.userId] = updatedWallet;
    return updatedWallet;
  }
}

