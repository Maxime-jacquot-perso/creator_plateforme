enum ContentType {
  image,
  video,
}

enum ContentAccessType {
  free,
  subscription,
  payPerView,
}

class ContentEntity {
  final String id;
  final String creatorId;
  final ContentType type;
  final String url;
  final String? thumbnailUrl;
  final String? caption;
  final List<String>? tags;
  final ContentAccessType accessType;
  final double? price; // Si payPerView
  final DateTime createdAt;
  final int viewCount;
  final int likeCount;
  final bool allowDownload;
  final bool isDownloadAuthorized; // Si le créateur a autorisé le téléchargement
  final String? downloadAuthorizationUserId; // Qui a été autorisé
  
  ContentEntity({
    required this.id,
    required this.creatorId,
    required this.type,
    required this.url,
    this.thumbnailUrl,
    this.caption,
    this.tags,
    required this.accessType,
    this.price,
    required this.createdAt,
    this.viewCount = 0,
    this.likeCount = 0,
    this.allowDownload = false,
    this.isDownloadAuthorized = false,
    this.downloadAuthorizationUserId,
  });
}

