import 'package:equatable/equatable.dart';

/// Modelo de comercio aliado
/// 
/// Representa un comercio donde los usuarios pueden
/// canjear sus EcoCoins por beneficios.
class Commerce extends Equatable {
  final String id;
  final String name;
  final String type;
  final String address;
  final double? latitude;
  final double? longitude;
  final bool isActive;

  const Commerce({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    this.latitude,
    this.longitude,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        address,
        latitude,
        longitude,
        isActive,
      ];
}


