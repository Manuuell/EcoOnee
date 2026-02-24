import '../models/eco_center.dart';

/// Repositorio de centros EcoOne
/// 
/// Define las operaciones relacionadas con centros de reciclaje.
abstract class CentersRepository {
  /// Obtiene todos los centros activos
  Future<List<EcoCenter>> getAllCenters();

  /// Obtiene un centro por su ID
  Future<EcoCenter> getCenterById(String centerId);

  /// Obtiene centros cercanos a una ubicación
  Future<List<EcoCenter>> getCentersNearby({
    required double latitude,
    required double longitude,
    double radiusKm = 10.0,
  });
}

