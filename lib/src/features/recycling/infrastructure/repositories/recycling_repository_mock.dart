import 'dart:math';
import '../../domain/models/recycling_delivery.dart';
import '../../domain/models/material.dart';
import '../../domain/repositories/recycling_repository.dart';

/// Implementación mock del repositorio de reciclaje
class RecyclingRepositoryMock implements RecyclingRepository {
  final List<RecyclingDelivery> _deliveries = [];
  final List<Material> _materials = [];
  final Random _random = Random();

  RecyclingRepositoryMock() {
    _initializeMockData();
  }

  void _initializeMockData() {
    // Crear materiales de ejemplo
    _materials.addAll([
      const Material(
        id: 'mat1',
        name: 'PET',
        description: 'Botellas de plástico PET',
        ecoCoinsPerKg: 30.0,
      ),
      const Material(
        id: 'mat2',
        name: 'Vidrio',
        description: 'Botellas y envases de vidrio',
        ecoCoinsPerKg: 25.0,
      ),
      const Material(
        id: 'mat3',
        name: 'Papel',
        description: 'Papel y cartón',
        ecoCoinsPerKg: 20.0,
      ),
      const Material(
        id: 'mat4',
        name: 'Aluminio',
        description: 'Latas de aluminio',
        ecoCoinsPerKg: 40.0,
      ),
    ]);

    // Crear entregas de ejemplo
    _deliveries.addAll([
      RecyclingDelivery(
        id: 'del1',
        userId: '1',
        centerId: 'center1',
        materialId: 'mat1',
        weightKg: 5.0,
        ecoCoinsGenerated: 150.0,
        qrCode: 'QR001',
        deliveryDate: DateTime.now().subtract(const Duration(days: 15)),
        status: DeliveryStatus.completed,
      ),
      RecyclingDelivery(
        id: 'del2',
        userId: '1',
        centerId: 'center1',
        materialId: 'mat2',
        weightKg: 3.0,
        ecoCoinsGenerated: 75.0,
        qrCode: 'QR002',
        deliveryDate: DateTime.now().subtract(const Duration(days: 5)),
        status: DeliveryStatus.completed,
      ),
    ]);
  }

  @override
  Future<List<RecyclingDelivery>> getDeliveriesByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _deliveries
        .where((d) => d.userId == userId)
        .toList()
      ..sort((a, b) => b.deliveryDate.compareTo(a.deliveryDate));
  }

  @override
  Future<RecyclingDelivery> getDeliveryById(String deliveryId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _deliveries.firstWhere(
      (d) => d.id == deliveryId,
      orElse: () => throw Exception('Entrega no encontrada'),
    );
  }

  @override
  Future<RecyclingDelivery> createDelivery({
    required String userId,
    required String centerId,
    required String materialId,
    required double weightKg,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final material = await getMaterialById(materialId);
    final ecoCoinsGenerated = material.calculateEcoCoins(weightKg);
    final qrCode = 'QR${_random.nextInt(9999).toString().padLeft(4, '0')}';

    final delivery = RecyclingDelivery(
      id: 'del${_deliveries.length + 1}',
      userId: userId,
      centerId: centerId,
      materialId: materialId,
      weightKg: weightKg,
      ecoCoinsGenerated: ecoCoinsGenerated,
      qrCode: qrCode,
      deliveryDate: DateTime.now(),
      status: DeliveryStatus.completed,
    );

    _deliveries.add(delivery);
    return delivery;
  }

  @override
  Future<List<Material>> getAllMaterials() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _materials;
  }

  @override
  Future<Material> getMaterialById(String materialId) async {
    await Future.delayed(const Duration(milliseconds: 200));

    return _materials.firstWhere(
      (m) => m.id == materialId,
      orElse: () => throw Exception('Material no encontrado'),
    );
  }
}

