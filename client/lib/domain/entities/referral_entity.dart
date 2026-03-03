class ReferralEntity {
  final String id;
  final String referrerId; // ID de la personne qui parraine
  final String? referrerType; // 'creator' ou 'agency'
  final String referredUserId; // ID de la personne parrainée
  final String referralCode;
  final DateTime createdAt;
  final bool isActive;
  
  // Statistics
  final int totalReferrals;
  final double totalEarnings; // Commissions gagnées
  final List<ReferralTransaction> transactions;
  
  ReferralEntity({
    required this.id,
    required this.referrerId,
    this.referrerType,
    required this.referredUserId,
    required this.referralCode,
    required this.createdAt,
    this.isActive = true,
    this.totalReferrals = 0,
    this.totalEarnings = 0.0,
    this.transactions = const [],
  });
}

class ReferralTransaction {
  final String id;
  final String referralId;
  final String transactionType; // 'subscription', 'purchase', etc.
  final double amount;
  final double commission; // Montant de la commission
  final double commissionRate; // Pourcentage (ex: 10%)
  final DateTime createdAt;
  
  ReferralTransaction({
    required this.id,
    required this.referralId,
    required this.transactionType,
    required this.amount,
    required this.commission,
    required this.commissionRate,
    required this.createdAt,
  });
}

