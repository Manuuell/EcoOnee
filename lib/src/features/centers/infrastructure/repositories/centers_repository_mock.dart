import 'dart:math';
import '../../domain/models/eco_center.dart';
import '../../domain/repositories/centers_repository.dart';

/// Implementación mock del repositorio de centros
class CentersRepositoryMock implements CentersRepository {
  final List<EcoCenter> _centers = [];

  CentersRepositoryMock() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _centers.addAll([
      EcoCenter(
        id: 'center1',
        name: 'Centro EcoOne - Universidad Tecnológica de Bolívar',
        address: 'Campus Tecnológico, Universidad Tecnológica de Bolívar, Cartagena, Bolívar',
        latitude: 10.3919, // Coordenadas aproximadas de la UTB en Cartagena
        longitude: -75.5153,
        schedule: 'Lun - Vie: 8:00 AM - 5:00 PM',
        isActive: true,
        acceptedMaterialIds: ['mat1', 'mat2', 'mat3', 'mat4'], // PET, Vidrio, Papel, Aluminio
      ),
      EcoCenter(
        id: 'center2',
        name: 'Centro EcoOne - Barrio Nuevo Bosque',
        address: 'Barrio Nuevo Bosque, Cartagena, Bolívar',
        latitude: 10.4042, // Coordenadas aproximadas del barrio Nuevo Bosque
        longitude: -75.5078,
        schedule: 'Lun - Dom: 7:00 AM - 7:00 PM',
        isActive: true,
        acceptedMaterialIds: ['mat1', 'mat2', 'mat3', 'mat4'], // PET, Vidrio, Papel, Aluminio
      ),
    ]);
  }

  @override
  Future<List<EcoCenter>> getAllCenters() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _centers.where((c) => c.isActive).toList();
  }

  @override
  Future<EcoCenter> getCenterById(String centerId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _centers.firstWhere(
      (c) => c.id == centerId,
      orElse: () => throw Exception('Centro no encontrado'),
    );
  }

  @override
  Future<List<EcoCenter>> getCentersNearby({
    required double latitude,
    required double longitude,
    double radiusKm = 10.0,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final nearbyCenters = <EcoCenter>[];

    for (final center in _centers) {
      if (!center.isActive) continue;

      final distance = _calculateDistance(
        latitude,
        longitude,
        center.latitude,
        center.longitude,
      );

      if (distance <= radiusKm) {
        nearbyCenters.add(center);
      }
    }

    return nearbyCenters;
  }

  /// Calcula la distancia entre dos puntos en kilómetros (fórmula de Haversine)
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371; // Radio de la Tierra en km

    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _toRadians(double degrees) => degrees * (pi / 180);
}

