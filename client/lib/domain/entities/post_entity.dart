import 'package:creator_platform/domain/entities/media_item_entity.dart';

/// Représente un post créé par un créateur
/// Un post peut contenir plusieurs médias (photos/vidéos) avec différents niveaux d'accès
class PostEntity {
  final String id;
  final String creatorId;
  final String? caption;
  final String? description;
  final List<String>? tags;
  final List<MediaItemEntity> medias;
  final bool allowDownload;
  final DateTime createdAt;
  final int viewCount;
  final int likeCount;
  final int commentCount;

  PostEntity({
    required this.id,
    required this.creatorId,
    this.caption,
    this.description,
    this.tags,
    required this.medias,
    this.allowDownload = false,
    required this.createdAt,
    this.viewCount = 0,
    this.likeCount = 0,
    this.commentCount = 0,
  });

  /// Retourne true si au moins un média est gratuit
  bool get hasFreeContent => medias.any((m) => m.accessType == MediaAccessType.free);

  /// Retourne true si le post nécessite un abonnement pour voir tout le contenu
  bool get requiresSubscription =>
      medias.any((m) => m.accessType == MediaAccessType.subscription);

  /// Retourne true si le post contient du contenu payant
  bool get hasPayPerViewContent =>
      medias.any((m) => m.accessType == MediaAccessType.payPerView);

  /// Prix minimum pour accéder au contenu payant
  double? get minPrice {
    final payPerViewMedias = medias
        .where((m) => m.accessType == MediaAccessType.payPerView && m.price != null)
        .toList();

    if (payPerViewMedias.isEmpty) return null;

    return payPerViewMedias
        .map((m) => m.price!)
        .reduce((a, b) => a < b ? a : b);
  }

  /// Nombre de médias gratuits (pour afficher "X photos gratuites")
  int get freeMediaCount =>
      medias.where((m) => m.accessType == MediaAccessType.free).length;

  /// Nombre total de médias
  int get totalMediaCount => medias.length;
}
