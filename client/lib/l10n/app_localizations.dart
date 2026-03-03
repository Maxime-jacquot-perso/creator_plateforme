import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it')
  ];

  /// Le nom de l'application
  ///
  /// In fr, this message translates to:
  /// **'Creator Platform'**
  String get appName;

  /// No description provided for @common_cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get common_cancel;

  /// No description provided for @common_save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get common_save;

  /// No description provided for @common_delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get common_delete;

  /// No description provided for @common_edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get common_edit;

  /// No description provided for @common_confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get common_confirm;

  /// No description provided for @common_loading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement...'**
  String get common_loading;

  /// No description provided for @common_error.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get common_error;

  /// No description provided for @common_success.
  ///
  /// In fr, this message translates to:
  /// **'Succès'**
  String get common_success;

  /// No description provided for @common_retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get common_retry;

  /// No description provided for @common_back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get common_back;

  /// No description provided for @common_next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get common_next;

  /// No description provided for @common_done.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get common_done;

  /// No description provided for @common_search.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get common_search;

  /// No description provided for @auth_login.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get auth_login;

  /// No description provided for @auth_register.
  ///
  /// In fr, this message translates to:
  /// **'Inscription'**
  String get auth_register;

  /// No description provided for @auth_logout.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get auth_logout;

  /// No description provided for @auth_email.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get auth_email;

  /// No description provided for @auth_password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get auth_password;

  /// No description provided for @auth_confirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get auth_confirmPassword;

  /// No description provided for @auth_forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get auth_forgotPassword;

  /// No description provided for @auth_dontHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas de compte ?'**
  String get auth_dontHaveAccount;

  /// No description provided for @auth_alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un compte ?'**
  String get auth_alreadyHaveAccount;

  /// No description provided for @auth_signIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get auth_signIn;

  /// No description provided for @auth_signUp.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get auth_signUp;

  /// No description provided for @auth_firstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get auth_firstName;

  /// No description provided for @auth_lastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get auth_lastName;

  /// No description provided for @auth_username.
  ///
  /// In fr, this message translates to:
  /// **'Nom d\'utilisateur'**
  String get auth_username;

  /// No description provided for @auth_birthDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance'**
  String get auth_birthDate;

  /// No description provided for @auth_phoneNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get auth_phoneNumber;

  /// No description provided for @auth_address.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get auth_address;

  /// No description provided for @auth_city.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get auth_city;

  /// No description provided for @auth_country.
  ///
  /// In fr, this message translates to:
  /// **'Pays'**
  String get auth_country;

  /// No description provided for @auth_postalCode.
  ///
  /// In fr, this message translates to:
  /// **'Code postal'**
  String get auth_postalCode;

  /// No description provided for @auth_gender.
  ///
  /// In fr, this message translates to:
  /// **'Genre'**
  String get auth_gender;

  /// No description provided for @auth_gender_male.
  ///
  /// In fr, this message translates to:
  /// **'Homme'**
  String get auth_gender_male;

  /// No description provided for @auth_gender_female.
  ///
  /// In fr, this message translates to:
  /// **'Femme'**
  String get auth_gender_female;

  /// No description provided for @auth_gender_other.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get auth_gender_other;

  /// No description provided for @creator_profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil créateur'**
  String get creator_profile;

  /// No description provided for @creator_followers.
  ///
  /// In fr, this message translates to:
  /// **'Abonnés'**
  String get creator_followers;

  /// No description provided for @creator_following.
  ///
  /// In fr, this message translates to:
  /// **'Abonnements'**
  String get creator_following;

  /// No description provided for @creator_posts.
  ///
  /// In fr, this message translates to:
  /// **'Publications'**
  String get creator_posts;

  /// No description provided for @creator_subscribe.
  ///
  /// In fr, this message translates to:
  /// **'S\'abonner'**
  String get creator_subscribe;

  /// No description provided for @creator_subscribed.
  ///
  /// In fr, this message translates to:
  /// **'Abonné'**
  String get creator_subscribed;

  /// Prix d'abonnement mensuel
  ///
  /// In fr, this message translates to:
  /// **'{price} €/mois'**
  String creator_price_per_month(String price);

  /// No description provided for @creator_bio.
  ///
  /// In fr, this message translates to:
  /// **'Biographie'**
  String get creator_bio;

  /// No description provided for @creator_content.
  ///
  /// In fr, this message translates to:
  /// **'Contenu'**
  String get creator_content;

  /// No description provided for @creator_private_profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil privé'**
  String get creator_private_profile;

  /// No description provided for @creator_subscribe_to_view.
  ///
  /// In fr, this message translates to:
  /// **'Abonnez-vous pour voir le contenu'**
  String get creator_subscribe_to_view;

  /// No description provided for @content_image.
  ///
  /// In fr, this message translates to:
  /// **'Image'**
  String get content_image;

  /// No description provided for @content_video.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get content_video;

  /// No description provided for @content_free.
  ///
  /// In fr, this message translates to:
  /// **'Gratuit'**
  String get content_free;

  /// No description provided for @content_subscription.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement requis'**
  String get content_subscription;

  /// No description provided for @content_payPerView.
  ///
  /// In fr, this message translates to:
  /// **'Paiement à l\'unité'**
  String get content_payPerView;

  /// No description provided for @content_buy.
  ///
  /// In fr, this message translates to:
  /// **'Acheter'**
  String get content_buy;

  /// Prix du contenu
  ///
  /// In fr, this message translates to:
  /// **'{price} €'**
  String content_price(String price);

  /// No description provided for @content_download.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get content_download;

  /// No description provided for @content_download_authorized.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement autorisé'**
  String get content_download_authorized;

  /// No description provided for @content_request_download.
  ///
  /// In fr, this message translates to:
  /// **'Demander l\'autorisation'**
  String get content_request_download;

  /// No description provided for @agency_dashboard.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord agence'**
  String get agency_dashboard;

  /// No description provided for @agency_creators.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs'**
  String get agency_creators;

  /// No description provided for @agency_revenue.
  ///
  /// In fr, this message translates to:
  /// **'Revenus'**
  String get agency_revenue;

  /// No description provided for @agency_analytics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get agency_analytics;

  /// No description provided for @agency_revenue_share.
  ///
  /// In fr, this message translates to:
  /// **'Répartition des revenus'**
  String get agency_revenue_share;

  /// Part de l'agence par défaut
  ///
  /// In fr, this message translates to:
  /// **'Part par défaut : {percentage}%'**
  String agency_default_share(String percentage);

  /// No description provided for @subscription_active.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get subscription_active;

  /// No description provided for @subscription_cancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get subscription_cancelled;

  /// No description provided for @subscription_expired.
  ///
  /// In fr, this message translates to:
  /// **'Expiré'**
  String get subscription_expired;

  /// No description provided for @subscription_pending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get subscription_pending;

  /// No description provided for @subscription_manage.
  ///
  /// In fr, this message translates to:
  /// **'Gérer l\'abonnement'**
  String get subscription_manage;

  /// No description provided for @subscription_cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'abonnement'**
  String get subscription_cancel;

  /// No description provided for @referral_code.
  ///
  /// In fr, this message translates to:
  /// **'Code de parrainage'**
  String get referral_code;

  /// Code de parrainage de l'utilisateur
  ///
  /// In fr, this message translates to:
  /// **'Votre code : {code}'**
  String referral_your_code(String code);

  /// No description provided for @referral_share.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon code'**
  String get referral_share;

  /// No description provided for @referral_earnings.
  ///
  /// In fr, this message translates to:
  /// **'Gains du parrainage'**
  String get referral_earnings;

  /// No description provided for @referral_commission_subscription.
  ///
  /// In fr, this message translates to:
  /// **'10% sur les abonnements'**
  String get referral_commission_subscription;

  /// No description provided for @referral_commission_purchase.
  ///
  /// In fr, this message translates to:
  /// **'5% sur les achats'**
  String get referral_commission_purchase;

  /// No description provided for @settings_title.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings_title;

  /// No description provided for @settings_profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get settings_profile;

  /// No description provided for @settings_language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get settings_language;

  /// No description provided for @settings_theme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get settings_theme;

  /// No description provided for @settings_notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_privacy.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get settings_privacy;

  /// No description provided for @settings_security.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get settings_security;

  /// No description provided for @settings_payment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get settings_payment;

  /// No description provided for @settings_about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get settings_about;

  /// No description provided for @error_network.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de connexion réseau'**
  String get error_network;

  /// No description provided for @error_server.
  ///
  /// In fr, this message translates to:
  /// **'Erreur serveur'**
  String get error_server;

  /// No description provided for @error_unauthorized.
  ///
  /// In fr, this message translates to:
  /// **'Non autorisé'**
  String get error_unauthorized;

  /// No description provided for @error_notFound.
  ///
  /// In fr, this message translates to:
  /// **'Ressource non trouvée'**
  String get error_notFound;

  /// No description provided for @error_unknown.
  ///
  /// In fr, this message translates to:
  /// **'Erreur inconnue'**
  String get error_unknown;

  /// No description provided for @error_validation.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de validation'**
  String get error_validation;

  /// No description provided for @error_email_invalid.
  ///
  /// In fr, this message translates to:
  /// **'Email invalide'**
  String get error_email_invalid;

  /// No description provided for @error_password_short.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins 8 caractères'**
  String get error_password_short;

  /// No description provided for @error_passwords_dont_match.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas'**
  String get error_passwords_dont_match;

  /// No description provided for @validation_required.
  ///
  /// In fr, this message translates to:
  /// **'Ce champ est requis'**
  String get validation_required;

  /// No description provided for @validation_email.
  ///
  /// In fr, this message translates to:
  /// **'Email invalide'**
  String get validation_email;

  /// Validation de longueur minimale
  ///
  /// In fr, this message translates to:
  /// **'Minimum {length} caractères'**
  String validation_min_length(int length);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
