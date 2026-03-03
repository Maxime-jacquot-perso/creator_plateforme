class AgencyEntity {
  final String id;
  final String userId;
  final String name;
  final String? description;
  final String? logoUrl;
  final List<String> creatorIds;
  final DateTime createdAt;
  final bool isVerified;
  
  // Revenue settings
  final double defaultRevenueShare; // Pourcentage par défaut (0-100)
  final Map<String, double>? customRevenueShares; // Par créateur si différent
  
  // Statistics
  final int totalCreators;
  final int totalFollowers;
  final double totalRevenue;
  
  AgencyEntity({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    this.logoUrl,
    required this.creatorIds,
    required this.createdAt,
    this.isVerified = false,
    this.defaultRevenueShare = 30.0, // 30% par défaut
    this.customRevenueShares,
    this.totalCreators = 0,
    this.totalFollowers = 0,
    this.totalRevenue = 0.0,
  });
}

