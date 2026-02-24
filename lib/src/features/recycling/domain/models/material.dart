import 'package:equatable/equatable.dart';

/// Modelo de material reciclable
/// 
/// Representa un tipo de material que puede ser reciclado
/// y su valor en EcoCoins por kilogramo.
class Material extends Equatable {
  final String id;
  final String name;
  final String description;
  final double ecoCoinsPerKg;

  const Material({
    required this.id,
    required this.name,
    required this.description,
    required this.ecoCoinsPerKg,
  });

  /// Calcula los EcoCoins generados para un peso dado
  double calculateEcoCoins(double weightKg) {
    return weightKg * ecoCoinsPerKg;
  }

  @override
  List<Object?> get props => [id, name, description, ecoCoinsPerKg];
}


