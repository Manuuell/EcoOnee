import '../../domain/models/commerce.dart';
import '../../domain/models/redemption.dart';
import '../../domain/repositories/commerce_repository.dart';

/// Implementación mock del repositorio de comercios
class CommerceRepositoryMock implements CommerceRepository {
  final List<Commerce> _commerces = [];
  final List<Redemption> _redemptions = [];

  CommerceRepositoryMock() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _commerces.addAll([
      const Commerce(
        id: 'comm1',
        name: 'Café Verde',
        type: 'Restaurante',
        address: 'Av. Principal 100',
        latitude: -12.0464,
        longitude: -77.0428,
        isActive: true,
      ),
      const Commerce(
        id: 'comm2',
        name: 'Tienda Eco',
        type: 'Retail',
        address: 'Av. Sur 200',
        latitude: -12.1564,
        longitude: -77.0028,
        isActive: true,
      ),
    ]);

    _redemptions.addAll([
      Redemption(
        id: 'red1',
        userId: '1',
        commerceId: 'comm1',
        ecoCoinsUsed: 50.0,
        benefitDescription: 'Descuento del 20% en menú',
        date: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ]);
  }

  @override
  Future<List<Commerce>> getAllCommerces() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _commerces.where((c) => c.isActive).toList();
  }

  @override
  Future<Commerce> getCommerceById(String commerceId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _commerces.firstWhere(
      (c) => c.id == commerceId,
      orElse: () => throw Exception('Comercio no encontrado'),
    );
  }

  @override
  Future<List<Redemption>> getRedemptionsByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _redemptions
        .where((r) => r.userId == userId)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Future<List<Redemption>> getRedemptionsByCommerceId(
    String commerceId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _redemptions
        .where((r) => r.commerceId == commerceId)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Future<Redemption> createRedemption({
    required String userId,
    required String commerceId,
    required double ecoCoinsUsed,
    required String benefitDescription,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final redemption = Redemption(
      id: 'red${_redemptions.length + 1}',
      userId: userId,
      commerceId: commerceId,
      ecoCoinsUsed: ecoCoinsUsed,
      benefitDescription: benefitDescription,
      date: DateTime.now(),
    );

    _redemptions.add(redemption);
    return redemption;
  }
}

