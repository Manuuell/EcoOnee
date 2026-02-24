import '../models/referral.dart';

/// Repositorio de referidos
/// 
/// Define las operaciones relacionadas con el sistema de referidos.
abstract class ReferralRepository {
  /// Obtiene los referidos de un usuario
  Future<List<Referral>> getReferralsByUserId(String userId);

  /// Obtiene un referido por su ID
  Future<Referral> getReferralById(String referralId);

  /// Crea un nuevo referido
  Future<Referral> createReferral({
    required String referrerId,
    required String referredId,
  });

  /// Verifica si un código de referido es válido
  Future<bool> isValidReferralCode(String referralCode);
}

