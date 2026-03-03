import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/domain/entities/referral_entity.dart';
import 'package:creator_platform/domain/repositories/referral_repository.dart';

class ReferralRepositoryImpl implements ReferralRepository {
  final ApiService apiService;
  
  ReferralRepositoryImpl(this.apiService);
  
  @override
  Future<ReferralEntity> createReferralCode(String userId, {String? referrerType}) async {
    try {
      final response = await apiService.createReferralCode({
        'userId': userId,
        'referrerType': referrerType,
      });
      return _mapToReferralEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur création code parrainage: $e');
    }
  }
  
  @override
  Future<ReferralEntity?> getReferralByCode(String code) async {
    // TODO: Implémenter
    return null;
  }
  
  @override
  Future<ReferralEntity> getReferralStats(String userId) async {
    try {
      final response = await apiService.getReferralStats(userId);
      return _mapToReferralEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur chargement stats parrainage: $e');
    }
  }
  
  @override
  Future<List<ReferralTransaction>> getReferralTransactions(String referralId) async {
    // TODO: Implémenter
    return [];
  }
  
  @override
  Future<void> applyReferralCode(String code, String newUserId) async {
    // TODO: Implémenter
  }
  
  @override
  Future<double> calculateCommission(double amount, String transactionType) async {
    // Logique de calcul de commission
    // Exemple: 10% pour les abonnements, 5% pour les achats à l'unité
    switch (transactionType.toLowerCase()) {
      case 'subscription':
        return amount * 0.10; // 10%
      case 'purchase':
        return amount * 0.05; // 5%
      default:
        return 0.0;
    }
  }
  
  ReferralEntity _mapToReferralEntity(Map<String, dynamic> json) {
    return ReferralEntity(
      id: json['id'] as String,
      referrerId: json['referrerId'] as String,
      referrerType: json['referrerType'] as String?,
      referredUserId: json['referredUserId'] as String,
      referralCode: json['referralCode'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isActive: json['isActive'] as bool? ?? true,
      totalReferrals: json['totalReferrals'] as int? ?? 0,
      totalEarnings: json['totalEarnings'] != null
          ? (json['totalEarnings'] as num).toDouble()
          : 0.0,
      transactions: json['transactions'] != null
          ? (json['transactions'] as List)
              .map((t) => _mapToTransaction(t as Map<String, dynamic>))
              .toList()
          : [],
    );
  }
  
  ReferralTransaction _mapToTransaction(Map<String, dynamic> json) {
    return ReferralTransaction(
      id: json['id'] as String,
      referralId: json['referralId'] as String,
      transactionType: json['transactionType'] as String,
      amount: (json['amount'] as num).toDouble(),
      commission: (json['commission'] as num).toDouble(),
      commissionRate: (json['commissionRate'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

