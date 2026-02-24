import 'package:equatable/equatable.dart';

/// Modelo de entrega de reciclaje
/// 
/// Representa una entrega de material reciclable realizada
/// por un usuario en un centro EcoOne.
class RecyclingDelivery extends Equatable {
  final String id;
  final String userId;
  final String centerId;
  final String materialId;
  final double weightKg;
  final double ecoCoinsGenerated;
  final String qrCode;
  final DateTime deliveryDate;
  final DeliveryStatus status;

  const RecyclingDelivery({
    required this.id,
    required this.userId,
    required this.centerId,
    required this.materialId,
    required this.weightKg,
    required this.ecoCoinsGenerated,
    required this.qrCode,
    required this.deliveryDate,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        centerId,
        materialId,
        weightKg,
        ecoCoinsGenerated,
        qrCode,
        deliveryDate,
        status,
      ];
}

/// Estado de una entrega
enum DeliveryStatus {
  pending,
  completed,
  cancelled,
}


