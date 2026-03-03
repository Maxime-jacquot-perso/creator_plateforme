// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Creator Platform';

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_edit => 'Modifier';

  @override
  String get common_confirm => 'Confirmer';

  @override
  String get common_loading => 'Chargement...';

  @override
  String get common_error => 'Erreur';

  @override
  String get common_success => 'Succès';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_back => 'Retour';

  @override
  String get common_next => 'Suivant';

  @override
  String get common_done => 'Terminé';

  @override
  String get common_search => 'Rechercher';

  @override
  String get auth_login => 'Connexion';

  @override
  String get auth_register => 'Inscription';

  @override
  String get auth_logout => 'Déconnexion';

  @override
  String get auth_email => 'Email';

  @override
  String get auth_password => 'Mot de passe';

  @override
  String get auth_confirmPassword => 'Confirmer le mot de passe';

  @override
  String get auth_forgotPassword => 'Mot de passe oublié ?';

  @override
  String get auth_dontHaveAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get auth_alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get auth_signIn => 'Se connecter';

  @override
  String get auth_signUp => 'S\'inscrire';

  @override
  String get auth_firstName => 'Prénom';

  @override
  String get auth_lastName => 'Nom';

  @override
  String get auth_username => 'Nom d\'utilisateur';

  @override
  String get auth_birthDate => 'Date de naissance';

  @override
  String get auth_phoneNumber => 'Numéro de téléphone';

  @override
  String get auth_address => 'Adresse';

  @override
  String get auth_city => 'Ville';

  @override
  String get auth_country => 'Pays';

  @override
  String get auth_postalCode => 'Code postal';

  @override
  String get auth_gender => 'Genre';

  @override
  String get auth_gender_male => 'Homme';

  @override
  String get auth_gender_female => 'Femme';

  @override
  String get auth_gender_other => 'Autre';

  @override
  String get creator_profile => 'Profil créateur';

  @override
  String get creator_followers => 'Abonnés';

  @override
  String get creator_following => 'Abonnements';

  @override
  String get creator_posts => 'Publications';

  @override
  String get creator_subscribe => 'S\'abonner';

  @override
  String get creator_subscribed => 'Abonné';

  @override
  String creator_price_per_month(String price) {
    return '$price €/mois';
  }

  @override
  String get creator_bio => 'Biographie';

  @override
  String get creator_content => 'Contenu';

  @override
  String get creator_private_profile => 'Profil privé';

  @override
  String get creator_subscribe_to_view => 'Abonnez-vous pour voir le contenu';

  @override
  String get content_image => 'Image';

  @override
  String get content_video => 'Vidéo';

  @override
  String get content_free => 'Gratuit';

  @override
  String get content_subscription => 'Abonnement requis';

  @override
  String get content_payPerView => 'Paiement à l\'unité';

  @override
  String get content_buy => 'Acheter';

  @override
  String content_price(String price) {
    return '$price €';
  }

  @override
  String get content_download => 'Télécharger';

  @override
  String get content_download_authorized => 'Téléchargement autorisé';

  @override
  String get content_request_download => 'Demander l\'autorisation';

  @override
  String get agency_dashboard => 'Tableau de bord agence';

  @override
  String get agency_creators => 'Créateurs';

  @override
  String get agency_revenue => 'Revenus';

  @override
  String get agency_analytics => 'Statistiques';

  @override
  String get agency_revenue_share => 'Répartition des revenus';

  @override
  String agency_default_share(String percentage) {
    return 'Part par défaut : $percentage%';
  }

  @override
  String get subscription_active => 'Actif';

  @override
  String get subscription_cancelled => 'Annulé';

  @override
  String get subscription_expired => 'Expiré';

  @override
  String get subscription_pending => 'En attente';

  @override
  String get subscription_manage => 'Gérer l\'abonnement';

  @override
  String get subscription_cancel => 'Annuler l\'abonnement';

  @override
  String get referral_code => 'Code de parrainage';

  @override
  String referral_your_code(String code) {
    return 'Votre code : $code';
  }

  @override
  String get referral_share => 'Partager mon code';

  @override
  String get referral_earnings => 'Gains du parrainage';

  @override
  String get referral_commission_subscription => '10% sur les abonnements';

  @override
  String get referral_commission_purchase => '5% sur les achats';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settings_profile => 'Profil';

  @override
  String get settings_language => 'Langue';

  @override
  String get settings_theme => 'Thème';

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_privacy => 'Confidentialité';

  @override
  String get settings_security => 'Sécurité';

  @override
  String get settings_payment => 'Paiement';

  @override
  String get settings_about => 'À propos';

  @override
  String get error_network => 'Erreur de connexion réseau';

  @override
  String get error_server => 'Erreur serveur';

  @override
  String get error_unauthorized => 'Non autorisé';

  @override
  String get error_notFound => 'Ressource non trouvée';

  @override
  String get error_unknown => 'Erreur inconnue';

  @override
  String get error_validation => 'Erreur de validation';

  @override
  String get error_email_invalid => 'Email invalide';

  @override
  String get error_password_short =>
      'Le mot de passe doit contenir au moins 8 caractères';

  @override
  String get error_passwords_dont_match =>
      'Les mots de passe ne correspondent pas';

  @override
  String get validation_required => 'Ce champ est requis';

  @override
  String get validation_email => 'Email invalide';

  @override
  String validation_min_length(int length) {
    return 'Minimum $length caractères';
  }
}
