enum UserRole {
  client,
  creator,
  agency,
}

class UserEntity {
  final String id;
  final String? email; // Optionnel car le backend ne le retourne pas toujours (sécurité)
  final String username;
  final UserRole role;
  final String? displayName;
  final String? avatarUrl;
  final DateTime createdAt;
  final bool isVerified;
  
  // Creator specific
  final String? creatorId;
  final bool? isPrivateProfile;
  final int? followerCount;
  
  // Agency specific
  final String? agencyId;
  final List<String>? managedCreatorIds;
  
  UserEntity({
    required this.id,
    this.email, // Optionnel
    required this.username,
    required this.role,
    this.displayName,
    this.avatarUrl,
    required this.createdAt,
    this.isVerified = false,
    this.creatorId,
    this.isPrivateProfile,
    this.followerCount,
    this.agencyId,
    this.managedCreatorIds,
  });
}

