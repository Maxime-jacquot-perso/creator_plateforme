class CreatorEntity {
  final String id;
  final String userId;
  final String username;
  final String? displayName;
  final String? bio;
  final String? avatarUrl;
  final String? coverImageUrl;
  final bool isPrivate;
  final int followerCount;
  final int followingCount;
  final int contentCount;
  final DateTime createdAt;
  final bool isVerified;
  final List<String>? categoryTags;
  
  // Monetization
  final double? subscriptionPrice;
  final bool? hasSubscription;
  final double? payPerContentPrice;
  
  // Agency relation
  final String? agencyId;
  final double? agencyRevenueShare; // Pourcentage pour l'agence (0-100)
  
  CreatorEntity({
    required this.id,
    required this.userId,
    required this.username,
    this.displayName,
    this.bio,
    this.avatarUrl,
    this.coverImageUrl,
    this.isPrivate = false,
    this.followerCount = 0,
    this.followingCount = 0,
    this.contentCount = 0,
    required this.createdAt,
    this.isVerified = false,
    this.categoryTags,
    this.subscriptionPrice,
    this.hasSubscription,
    this.payPerContentPrice,
    this.agencyId,
    this.agencyRevenueShare,
  });
}

