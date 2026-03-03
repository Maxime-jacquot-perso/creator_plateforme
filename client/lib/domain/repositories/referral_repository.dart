import 'package:creator_platform/domain/entities/referral_entity.dart';

abstract class ReferralRepository {
  Future<ReferralEntity> createReferralCode(String userId, {String? referrerType});
  Future<ReferralEntity?> getReferralByCode(String code);
  Future<ReferralEntity> getReferralStats(String userId);
  Future<List<ReferralTransaction>> getReferralTransactions(String referralId);
  Future<void> applyReferralCode(String code, String newUserId);
  Future<double> calculateCommission(double amount, String transactionType);
}

