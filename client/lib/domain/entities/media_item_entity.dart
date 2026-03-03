enum MediaType {
  image,
  video,
}

enum MediaAccessType {
  free,
  subscription,
  payPerView,
}

/// Représente un média individuel dans un post
/// Chaque média peut avoir son propre niveau d'accès et prix
class MediaItemEntity {
  final String id;
  final String postId;
  final MediaType type;
  final String url;
  final String? thumbnailUrl;
  final int order; // Position dans le carousel
  final MediaAccessType accessType;
  final double? price; // Prix si payPerView
  final int? durationSeconds; // Pour les vidéos
  final int? width;
  final int? height;

  MediaItemEntity({
    required this.id,
    required this.postId,
    required this.type,
    required this.url,
    this.thumbnailUrl,
    required this.order,
    required this.accessType,
    this.price,
    this.durationSeconds,
    this.width,
    this.height,
  });

  /// Retourne true si ce média est accessible gratuitement
  bool get isFree => accessType == MediaAccessType.free;

  /// Retourne true si ce média nécessite un abonnement
  bool get requiresSubscription => accessType == MediaAccessType.subscription;

  /// Retourne true si ce média est payant à l'unité
  bool get isPayPerView => accessType == MediaAccessType.payPerView;

  /// Copie avec modifications
  MediaItemEntity copyWith({
    String? id,
    String? postId,
    MediaType? type,
    String? url,
    String? thumbnailUrl,
    int? order,
    MediaAccessType? accessType,
    double? price,
    int? durationSeconds,
    int? width,
    int? height,
  }) {
    return MediaItemEntity(
      id: id ?? this.id,
      postId: postId ?? this.postId,
      type: type ?? this.type,
      url: url ?? this.url,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      order: order ?? this.order,
      accessType: accessType ?? this.accessType,
      price: price ?? this.price,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}

/// Template de configuration d'accès pour faciliter la création de posts
enum AccessTemplate {
  allFree,
  allSubscription,
  allPayPerView,
  firstFreeRestSubscription,
  firstTwoFreeRestSubscription,
  firstFreeRestPayPerView,
  custom,
}

extension AccessTemplateExtension on AccessTemplate {
  String get displayName {
    switch (this) {
      case AccessTemplate.allFree:
        return 'Tout gratuit';
      case AccessTemplate.allSubscription:
        return 'Tout pour abonnés';
      case AccessTemplate.allPayPerView:
        return 'Tout payant';
      case AccessTemplate.firstFreeRestSubscription:
        return '1ère gratuite, reste abonné';
      case AccessTemplate.firstTwoFreeRestSubscription:
        return '2 premières gratuites, reste abonné';
      case AccessTemplate.firstFreeRestPayPerView:
        return '1ère gratuite, reste payant';
      case AccessTemplate.custom:
        return 'Personnalisé';
    }
  }

  String get description {
    switch (this) {
      case AccessTemplate.allFree:
        return 'Tout le contenu est accessible à tous';
      case AccessTemplate.allSubscription:
        return 'Tout le contenu nécessite un abonnement';
      case AccessTemplate.allPayPerView:
        return 'Chaque média est payant individuellement';
      case AccessTemplate.firstFreeRestSubscription:
        return 'La première photo/vidéo est gratuite (preview), le reste pour abonnés';
      case AccessTemplate.firstTwoFreeRestSubscription:
        return 'Les 2 premières sont gratuites, le reste pour abonnés';
      case AccessTemplate.firstFreeRestPayPerView:
        return 'La première est gratuite, le reste payant à l\'unité';
      case AccessTemplate.custom:
        return 'Configuration personnalisée par média';
    }
  }
}
