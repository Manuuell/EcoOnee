import '../models/recycling_delivery.dart';
import '../models/material.dart';

/// Repositorio de reciclaje
/// 
/// Define las operaciones relacionadas con entregas de reciclaje.
abstract class RecyclingRepository {
  /// Obtiene el historial de entregas de un usuario
  Future<List<RecyclingDelivery>> getDeliveriesByUserId(String userId);

  /// Obtiene una entrega por su ID
  Future<RecyclingDelivery> getDeliveryById(String deliveryId);

  /// Crea una nueva entrega
  Future<RecyclingDelivery> createDelivery({
    required String userId,
    required String centerId,
    required String materialId,
    required double weightKg,
  });

  /// Obtiene todos los materiales disponibles
  Future<List<Material>> getAllMaterials();

  /// Obtiene un material por su ID
  Future<Material> getMaterialById(String materialId);
}

