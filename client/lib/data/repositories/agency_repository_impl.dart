import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/domain/entities/agency_entity.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/domain/repositories/agency_repository.dart';

class AgencyRepositoryImpl implements AgencyRepository {
  final ApiService apiService;

  AgencyRepositoryImpl(this.apiService);

  @override
  Future<AgencyEntity> getAgency(String agencyId) async {
    try {
      final response = await apiService.getAgency(agencyId);
      return _mapToAgencyEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur chargement agence: $e');
    }
  }

  @override
  Future<List<CreatorEntity>> getAgencyCreators(String agencyId) async {
    try {
      final response = await apiService.getAgencyCreators(agencyId);
      return (response as List)
          .map((json) => _mapToCreatorEntity(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Erreur chargement créateurs agence: $e');
    }
  }

  @override
  Future<void> addCreatorToAgency(
    String agencyId,
    String creatorId, {
    double? customRevenueShare,
  }) async {
    // TODO: Implémenter
  }

  @override
  Future<void> removeCreatorFromAgency(
    String agencyId,
    String creatorId,
  ) async {
    // TODO: Implémenter
  }

  @override
  Future<void> updateRevenueShare(
    String agencyId,
    String creatorId,
    double revenueShare,
  ) async {
    // TODO: Implémenter
  }

  @override
  Future<Map<String, dynamic>> getAgencyAnalytics(
    String agencyId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    // TODO: Implémenter
    return {};
  }

  @override
  Future<List<Map<String, dynamic>>> getRevenueDistribution(
    String agencyId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    // TODO: Implémenter avec calcul de répartition
    // Exemple de structure retournée:
    // [
    //   {
    //     'creatorId': '...',
    //     'creatorName': '...',
    //     'totalRevenue': 1000.0,
    //     'agencyShare': 300.0, // 30%
    //     'creatorShare': 700.0, // 70%
    //   },
    //   ...
    // ]
    return [];
  }

  AgencyEntity _mapToAgencyEntity(Map<String, dynamic> json) {
    return AgencyEntity(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      logoUrl: json['logoUrl'] as String?,
      creatorIds: List<String>.from(json['creatorIds'] ?? []),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
      defaultRevenueShare: json['defaultRevenueShare'] != null
          ? (json['defaultRevenueShare'] as num).toDouble()
          : 30.0,
      customRevenueShares: json['customRevenueShares'] != null
          ? Map<String, double>.from(json['customRevenueShares'])
          : null,
      totalCreators: json['totalCreators'] as int? ?? 0,
      totalFollowers: json['totalFollowers'] as int? ?? 0,
      totalRevenue: json['totalRevenue'] != null
          ? (json['totalRevenue'] as num).toDouble()
          : 0.0,
    );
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
      agencyId: json['agencyId'] as String?,
      agencyRevenueShare: json['agencyRevenueShare'] != null
          ? (json['agencyRevenueShare'] as num).toDouble()
          : null,
    );
  }
}
