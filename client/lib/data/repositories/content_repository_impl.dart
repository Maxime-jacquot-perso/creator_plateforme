import 'package:creator_platform/data/datasources/remote/api_service.dart';
import 'package:creator_platform/domain/entities/content_entity.dart';
import 'package:creator_platform/domain/repositories/content_repository.dart';
import 'package:dio/dio.dart';

class ContentRepositoryImpl implements ContentRepository {
  final ApiService apiService;
  
  ContentRepositoryImpl(this.apiService);
  
  @override
  Future<ContentEntity> getContent(String contentId) async {
    try {
      final response = await apiService.getContent(contentId);
      return _mapToContentEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur chargement contenu: $e');
    }
  }
  
  @override
  Future<List<ContentEntity>> getCreatorContent(String creatorId, {int page = 1, int limit = 20}) async {
    try {
      final response = await apiService.getCreatorContent(creatorId);
      return (response as List)
          .map((json) => _mapToContentEntity(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Erreur chargement contenu créateur: $e');
    }
  }
  
  @override
  Future<List<ContentEntity>> getFeedContent({int page = 1, int limit = 20}) async {
    // TODO: Implémenter
    return [];
  }
  
  @override
  Future<ContentEntity> uploadContent({
    required String creatorId,
    required String filePath,
    required ContentType type,
    String? caption,
    List<String>? tags,
    required ContentAccessType accessType,
    double? price,
    bool allowDownload = false,
  }) async {
    try {
      final file = await MultipartFile.fromFile(filePath);
      
      final response = await apiService.uploadContent(
        files: [file],
        creatorId: creatorId,
        type: type.toString().split('.').last,
        accessType: accessType.toString().split('.').last,
        price: price?.toString(),
        caption: caption,
      );
      return _mapToContentEntity(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur upload contenu: $e');
    }
  }
  
  @override
  Future<void> deleteContent(String contentId) async {
    // TODO: Implémenter
  }
  
  @override
  Future<void> likeContent(String contentId) async {
    // TODO: Implémenter
  }
  
  @override
  Future<void> unlikeContent(String contentId) async {
    // TODO: Implémenter
  }
  
  @override
  Future<void> authorizeDownload(String contentId, String userId) async {
    // TODO: Implémenter - notification au créateur
  }
  
  @override
  Future<String> downloadContent(String contentId) async {
    // TODO: Implémenter avec watermark et métadonnées
    // Retourne l'URL de téléchargement avec métadonnées intégrées
    return '';
  }
  
  ContentEntity _mapToContentEntity(Map<String, dynamic> json) {
    return ContentEntity(
      id: json['id'] as String,
      creatorId: json['creatorId'] as String,
      type: _parseContentType(json['type'] as String),
      url: json['url'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      caption: json['caption'] as String?,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      accessType: _parseAccessType(json['accessType'] as String),
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      viewCount: json['viewCount'] as int? ?? 0,
      likeCount: json['likeCount'] as int? ?? 0,
      allowDownload: json['allowDownload'] as bool? ?? false,
      isDownloadAuthorized: json['isDownloadAuthorized'] as bool? ?? false,
      downloadAuthorizationUserId: json['downloadAuthorizationUserId'] as String?,
    );
  }
  
  ContentType _parseContentType(String type) {
    return type.toLowerCase() == 'video' ? ContentType.video : ContentType.image;
  }
  
  ContentAccessType _parseAccessType(String accessType) {
    switch (accessType.toLowerCase()) {
      case 'subscription':
        return ContentAccessType.subscription;
      case 'payperview':
        return ContentAccessType.payPerView;
      default:
        return ContentAccessType.free;
    }
  }
}

