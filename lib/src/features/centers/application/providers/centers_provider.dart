import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/eco_center.dart';
import '../../domain/repositories/centers_repository.dart';
import '../../infrastructure/repositories/centers_repository_mock.dart';

/// Provider del repositorio de centros
final centersRepositoryProvider = Provider<CentersRepository>((ref) {
  return CentersRepositoryMock();
});

/// Provider de todos los centros
final centersProvider = FutureProvider<List<EcoCenter>>((ref) async {
  final repository = ref.watch(centersRepositoryProvider);
  return repository.getAllCenters();
});


