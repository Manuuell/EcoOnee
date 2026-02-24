import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/commerce.dart';
import '../../domain/models/redemption.dart';
import '../../domain/repositories/commerce_repository.dart';
import '../../infrastructure/repositories/commerce_repository_mock.dart';
import '../../../auth/application/providers/auth_provider.dart';

/// Provider del repositorio de comercios
final commerceRepositoryProvider = Provider<CommerceRepository>((ref) {
  return CommerceRepositoryMock();
});

/// Provider de todos los comercios
final commercesProvider = FutureProvider<List<Commerce>>((ref) async {
  final repository = ref.watch(commerceRepositoryProvider);
  return repository.getAllCommerces();
});

/// Provider de canjes del usuario actual
final userRedemptionsProvider = FutureProvider<List<Redemption>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    return [];
  }

  final repository = ref.watch(commerceRepositoryProvider);
  return repository.getRedemptionsByUserId(user.id);
});


