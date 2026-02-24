import '../../domain/models/referral.dart';
import '../../domain/repositories/referral_repository.dart';
import '../../../../core/config/app_constants.dart';

/// Implementación mock del repositorio de referidos
class ReferralRepositoryMock implements ReferralRepository {
  final List<Referral> _referrals = [];

  @override
  Future<List<Referral>> getReferralsByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _referrals
        .where((r) => r.referrerId == userId)
        .toList()
      ..sort((a, b) => b.registrationDate.compareTo(a.registrationDate));
  }

  @override
  Future<Referral> getReferralById(String referralId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _referrals.firstWhere(
      (r) => r.id == referralId,
      orElse: () => throw Exception('Referido no encontrado'),
    );
  }

  @override
  Future<Referral> createReferral({
    required String referrerId,
    required String referredId,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final referral = Referral(
      id: 'ref${_referrals.length + 1}',
      referrerId: referrerId,
      referredId: referredId,
      registrationDate: DateTime.now(),
      ecoCoinsAwarded: AppConstants.ecoCoinsPerReferral,
    );

    _referrals.add(referral);
    return referral;
  }

  @override
  Future<bool> isValidReferralCode(String referralCode) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Simular validación (en producción se consultaría la base de datos)
    return referralCode.startsWith('REF') && referralCode.length >= 6;
  }
}

