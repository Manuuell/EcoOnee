import 'package:equatable/equatable.dart';

/// Modelo de centro EcoOne
/// 
/// Representa un centro de reciclaje donde los usuarios
/// pueden entregar materiales.
class EcoCenter extends Equatable {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String schedule;
  final bool isActive;
  final List<String> acceptedMaterialIds;

  const EcoCenter({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.schedule,
    required this.isActive,
    required this.acceptedMaterialIds,
  });

  /// Verifica si el centro acepta un material específico
  bool acceptsMaterial(String materialId) {
    return acceptedMaterialIds.contains(materialId);
  }

  @override
  List<Object?> get props => [
        id,
        name,
        address,
        latitude,
        longitude,
        schedule,
        isActive,
        acceptedMaterialIds,
      ];
}

