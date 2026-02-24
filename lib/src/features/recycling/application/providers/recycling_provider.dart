import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/recycling_delivery.dart';
import '../../domain/models/material.dart';
import '../../domain/repositories/recycling_repository.dart';
import '../../infrastructure/repositories/recycling_repository_mock.dart';
import '../../../auth/application/providers/auth_provider.dart';

/// Provider del repositorio de reciclaje
final recyclingRepositoryProvider = Provider<RecyclingRepository>((ref) {
  return RecyclingRepositoryMock();
});

/// Provider de materiales disponibles
final materialsProvider = FutureProvider<List<Material>>((ref) async {
  final repository = ref.watch(recyclingRepositoryProvider);
  return repository.getAllMaterials();
});

/// Provider del historial de entregas del usuario actual
final recyclingHistoryProvider = FutureProvider<List<RecyclingDelivery>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    return [];
  }

  final repository = ref.watch(recyclingRepositoryProvider);
  return repository.getDeliveriesByUserId(user.id);
});


