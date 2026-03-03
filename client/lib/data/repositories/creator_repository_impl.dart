import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/domain/repositories/creator_repository.dart';

class CreatorRepositoryImpl implements CreatorRepository {
  final ApiService apiService;

  CreatorRepositoryImpl(this.apiService);

  @override
  Future<CreatorEntity> getCreator(String creatorId) async {
    try {
      final response = await apiService.getCreator(creatorId);
      return _mapToCreatorEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur chargement créateur: $e');
    }
  }

  @override
  Future<List<CreatorEntity>> getFeaturedCreators() async {
    try {
      final response = await apiService.getFeaturedCreators(null);
      return (response as List)
          .map((json) => _mapToCreatorEntity(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Erreur chargement créateurs: $e');
    }
  }

  @override
  Future<List<CreatorEntity>> searchCreators(String query) async {
    try {
      final response = await apiService.getFeaturedCreators(query);
      return (response as List)
          .map((json) => _mapToCreatorEntity(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Erreur recherche créateurs: $e');
    }
  }

  @override
  Future<void> followCreator(String creatorId) async {
    try {
      await apiService.followCreator(creatorId);
    } catch (e) {
      throw Exception('Erreur abonnement: $e');
    }
  }

  @override
  Future<void> unfollowCreator(String creatorId) async {
    // TODO: Implémenter
  }

  @override
  Future<bool> requestFollowCreator(String creatorId) async {
    // TODO: Implémenter la demande d'abonnement pour profils privés
    return true;
  }

  @override
  Future<CreatorEntity> updateCreatorProfile(CreatorEntity creator) async {
    // TODO: Implémenter
    return creator;
  }

  @override
  Future<void> setProfilePrivacy(String creatorId, bool isPrivate) async {
    // TODO: Implémenter
  }

  CreatorEntity _mapToCreatorEntity(Map<String, dynamic> json) {
    return CreatorEntity(
      id: json['id'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      displayName: json['displayName'] as String?,
      bio: json['bio'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      isPrivate: json['isPrivate'] as bool? ?? false,
      followerCount: json['followerCount'] as int? ?? 0,
      followingCount: json['followingCount'] as int? ?? 0,
      contentCount: json['contentCount'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
      categoryTags: json['categoryTags'] != null
          ? List<String>.from(json['categoryTags'])
          : null,
      subscriptionPrice: json['subscriptionPrice'] != null
          ? (json['subscriptionPrice'] as num).toDouble()
          : null,
      hasSubscription: json['hasSubscription'] as bool?,
      payPerContentPrice: json['payPerContentPrice'] != null
          ? (json['payPerContentPrice'] as num).toDouble()
          : null,
      agencyId: json['agencyId'] as String?,
      agencyRevenueShare: json['agencyRevenueShare'] != null
          ? (json['agencyRevenueShare'] as num).toDouble()
          : null,
    );
  }
}
