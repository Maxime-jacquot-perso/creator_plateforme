import 'package:creator_platform/domain/entities/agency_entity.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';

abstract class AgencyRepository {
  Future<AgencyEntity> getAgency(String agencyId);
  Future<List<CreatorEntity>> getAgencyCreators(String agencyId);
  Future<void> addCreatorToAgency(String agencyId, String creatorId, {double? customRevenueShare});
  Future<void> removeCreatorFromAgency(String agencyId, String creatorId);
  Future<void> updateRevenueShare(String agencyId, String creatorId, double revenueShare);
  Future<Map<String, dynamic>> getAgencyAnalytics(String agencyId, {DateTime? startDate, DateTime? endDate});
  Future<List<Map<String, dynamic>>> getRevenueDistribution(String agencyId, {DateTime? startDate, DateTime? endDate});
}

