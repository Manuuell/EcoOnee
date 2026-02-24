import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/wallet.dart';
import '../../domain/models/eco_coin_movement.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../infrastructure/repositories/wallet_repository_mock.dart';
import '../../../auth/application/providers/auth_provider.dart';

/// Provider del repositorio de billetera
final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  return WalletRepositoryMock();
});

/// Provider de la billetera del usuario actual
final walletProvider = FutureProvider<Wallet>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    throw Exception('Usuario no autenticado');
  }

  final repository = ref.watch(walletRepositoryProvider);
  return repository.getWalletByUserId(user.id);
});

/// Provider de los movimientos de la billetera
final walletMovementsProvider = FutureProvider<List<EcoCoinMovement>>((ref) async {
  final wallet = await ref.watch(walletProvider.future);
  final repository = ref.watch(walletRepositoryProvider);
  return repository.getMovementsByWalletId(wallet.id);
});


