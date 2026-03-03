import 'package:creator_platform/domain/entities/content_entity.dart';

abstract class ContentRepository {
  Future<ContentEntity> getContent(String contentId);
  Future<List<ContentEntity>> getCreatorContent(String creatorId, {int page = 1, int limit = 20});
  Future<List<ContentEntity>> getFeedContent({int page = 1, int limit = 20});
  Future<ContentEntity> uploadContent({
    required String creatorId,
    required String filePath,
    required ContentType type,
    String? caption,
    List<String>? tags,
    required ContentAccessType accessType,
    double? price,
    bool allowDownload = false,
  });
  Future<void> deleteContent(String contentId);
  Future<void> likeContent(String contentId);
  Future<void> unlikeContent(String contentId);
  Future<void> authorizeDownload(String contentId, String userId);
  Future<String> downloadContent(String contentId); // Retourne l'URL de téléchargement avec métadonnées
}

