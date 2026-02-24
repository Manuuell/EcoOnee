import '../models/commerce.dart';
import '../models/redemption.dart';

/// Repositorio de comercios y canjes
/// 
/// Define las operaciones relacionadas con comercios aliados y canjes.
abstract class CommerceRepository {
  /// Obtiene todos los comercios activos
  Future<List<Commerce>> getAllCommerces();

  /// Obtiene un comercio por su ID
  Future<Commerce> getCommerceById(String commerceId);

  /// Obtiene los canjes de un usuario
  Future<List<Redemption>> getRedemptionsByUserId(String userId);

  /// Obtiene los canjes de un comercio
  Future<List<Redemption>> getRedemptionsByCommerceId(String commerceId);

  /// Crea un nuevo canje
  Future<Redemption> createRedemption({
    required String userId,
    required String commerceId,
    required double ecoCoinsUsed,
    required String benefitDescription,
  });
}

