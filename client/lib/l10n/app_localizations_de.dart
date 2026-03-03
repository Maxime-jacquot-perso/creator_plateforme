// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Creator Platform';

  @override
  String get common_cancel => 'Abbrechen';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_delete => 'Löschen';

  @override
  String get common_edit => 'Bearbeiten';

  @override
  String get common_confirm => 'Bestätigen';

  @override
  String get common_loading => 'Wird geladen...';

  @override
  String get common_error => 'Fehler';

  @override
  String get common_success => 'Erfolg';

  @override
  String get common_retry => 'Erneut versuchen';

  @override
  String get common_back => 'Zurück';

  @override
  String get common_next => 'Weiter';

  @override
  String get common_done => 'Fertig';

  @override
  String get common_search => 'Suchen';

  @override
  String get auth_login => 'Anmelden';

  @override
  String get auth_register => 'Registrieren';

  @override
  String get auth_logout => 'Abmelden';

  @override
  String get auth_email => 'E-Mail';

  @override
  String get auth_password => 'Passwort';

  @override
  String get auth_confirmPassword => 'Passwort bestätigen';

  @override
  String get auth_forgotPassword => 'Passwort vergessen?';

  @override
  String get auth_dontHaveAccount => 'Haben Sie kein Konto?';

  @override
  String get auth_alreadyHaveAccount => 'Haben Sie bereits ein Konto?';

  @override
  String get auth_signIn => 'Anmelden';

  @override
  String get auth_signUp => 'Registrieren';

  @override
  String get auth_firstName => 'Vorname';

  @override
  String get auth_lastName => 'Nachname';

  @override
  String get auth_username => 'Benutzername';

  @override
  String get auth_birthDate => 'Geburtsdatum';

  @override
  String get auth_phoneNumber => 'Telefonnummer';

  @override
  String get auth_address => 'Adresse';

  @override
  String get auth_city => 'Stadt';

  @override
  String get auth_country => 'Land';

  @override
  String get auth_postalCode => 'Postleitzahl';

  @override
  String get auth_gender => 'Geschlecht';

  @override
  String get auth_gender_male => 'Männlich';

  @override
  String get auth_gender_female => 'Weiblich';

  @override
  String get auth_gender_other => 'Andere';

  @override
  String get creator_profile => 'Creator-Profil';

  @override
  String get creator_followers => 'Follower';

  @override
  String get creator_following => 'Folgt';

  @override
  String get creator_posts => 'Beiträge';

  @override
  String get creator_subscribe => 'Abonnieren';

  @override
  String get creator_subscribed => 'Abonniert';

  @override
  String creator_price_per_month(String price) {
    return '$price €/Monat';
  }

  @override
  String get creator_bio => 'Biografie';

  @override
  String get creator_content => 'Inhalt';

  @override
  String get creator_private_profile => 'Privates Profil';

  @override
  String get creator_subscribe_to_view => 'Abonnieren, um Inhalte zu sehen';

  @override
  String get content_image => 'Bild';

  @override
  String get content_video => 'Video';

  @override
  String get content_free => 'Kostenlos';

  @override
  String get content_subscription => 'Abonnement erforderlich';

  @override
  String get content_payPerView => 'Pay-per-View';

  @override
  String get content_buy => 'Kaufen';

  @override
  String content_price(String price) {
    return '$price €';
  }

  @override
  String get content_download => 'Herunterladen';

  @override
  String get content_download_authorized => 'Download genehmigt';

  @override
  String get content_request_download => 'Genehmigung anfordern';

  @override
  String get agency_dashboard => 'Agentur-Dashboard';

  @override
  String get agency_creators => 'Creators';

  @override
  String get agency_revenue => 'Einnahmen';

  @override
  String get agency_analytics => 'Analyse';

  @override
  String get agency_revenue_share => 'Umsatzbeteiligung';

  @override
  String agency_default_share(String percentage) {
    return 'Standardanteil: $percentage%';
  }

  @override
  String get subscription_active => 'Aktiv';

  @override
  String get subscription_cancelled => 'Storniert';

  @override
  String get subscription_expired => 'Abgelaufen';

  @override
  String get subscription_pending => 'Ausstehend';

  @override
  String get subscription_manage => 'Abonnement verwalten';

  @override
  String get subscription_cancel => 'Abonnement kündigen';

  @override
  String get referral_code => 'Empfehlungscode';

  @override
  String referral_your_code(String code) {
    return 'Ihr Code: $code';
  }

  @override
  String get referral_share => 'Meinen Code teilen';

  @override
  String get referral_earnings => 'Empfehlungseinnahmen';

  @override
  String get referral_commission_subscription => '10% auf Abonnements';

  @override
  String get referral_commission_purchase => '5% auf Käufe';

  @override
  String get settings_title => 'Einstellungen';

  @override
  String get settings_profile => 'Profil';

  @override
  String get settings_language => 'Sprache';

  @override
  String get settings_theme => 'Design';

  @override
  String get settings_notifications => 'Benachrichtigungen';

  @override
  String get settings_privacy => 'Datenschutz';

  @override
  String get settings_security => 'Sicherheit';

  @override
  String get settings_payment => 'Zahlung';

  @override
  String get settings_about => 'Über';

  @override
  String get error_network => 'Netzwerkverbindungsfehler';

  @override
  String get error_server => 'Serverfehler';

  @override
  String get error_unauthorized => 'Nicht autorisiert';

  @override
  String get error_notFound => 'Ressource nicht gefunden';

  @override
  String get error_unknown => 'Unbekannter Fehler';

  @override
  String get error_validation => 'Validierungsfehler';

  @override
  String get error_email_invalid => 'Ungültige E-Mail';

  @override
  String get error_password_short =>
      'Das Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get error_passwords_dont_match => 'Passwörter stimmen nicht überein';

  @override
  String get validation_required => 'Dieses Feld ist erforderlich';

  @override
  String get validation_email => 'Ungültige E-Mail';

  @override
  String validation_min_length(int length) {
    return 'Mindestens $length Zeichen';
  }
}
