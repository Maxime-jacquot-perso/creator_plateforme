import 'package:creator_platform/domain/entities/creator_entity.dart';

abstract class CreatorRepository {
  Future<CreatorEntity> getCreator(String creatorId);
  Future<List<CreatorEntity>> getFeaturedCreators();
  Future<List<CreatorEntity>> searchCreators(String query);
  Future<void> followCreator(String creatorId);
  Future<void> unfollowCreator(String creatorId);
  Future<bool> requestFollowCreator(String creatorId); // Pour profils privés
  Future<CreatorEntity> updateCreatorProfile(CreatorEntity creator);
  Future<void> setProfilePrivacy(String creatorId, bool isPrivate);
}

