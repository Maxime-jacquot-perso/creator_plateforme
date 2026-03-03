// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Creator Platform';

  @override
  String get common_cancel => 'Annulla';

  @override
  String get common_save => 'Salva';

  @override
  String get common_delete => 'Elimina';

  @override
  String get common_edit => 'Modifica';

  @override
  String get common_confirm => 'Conferma';

  @override
  String get common_loading => 'Caricamento...';

  @override
  String get common_error => 'Errore';

  @override
  String get common_success => 'Successo';

  @override
  String get common_retry => 'Riprova';

  @override
  String get common_back => 'Indietro';

  @override
  String get common_next => 'Avanti';

  @override
  String get common_done => 'Fatto';

  @override
  String get common_search => 'Cerca';

  @override
  String get auth_login => 'Accedi';

  @override
  String get auth_register => 'Registrati';

  @override
  String get auth_logout => 'Esci';

  @override
  String get auth_email => 'Email';

  @override
  String get auth_password => 'Password';

  @override
  String get auth_confirmPassword => 'Conferma password';

  @override
  String get auth_forgotPassword => 'Password dimenticata?';

  @override
  String get auth_dontHaveAccount => 'Non hai un account?';

  @override
  String get auth_alreadyHaveAccount => 'Hai già un account?';

  @override
  String get auth_signIn => 'Accedi';

  @override
  String get auth_signUp => 'Registrati';

  @override
  String get auth_firstName => 'Nome';

  @override
  String get auth_lastName => 'Cognome';

  @override
  String get auth_username => 'Nome utente';

  @override
  String get auth_birthDate => 'Data di nascita';

  @override
  String get auth_phoneNumber => 'Numero di telefono';

  @override
  String get auth_address => 'Indirizzo';

  @override
  String get auth_city => 'Città';

  @override
  String get auth_country => 'Paese';

  @override
  String get auth_postalCode => 'Codice postale';

  @override
  String get auth_gender => 'Genere';

  @override
  String get auth_gender_male => 'Maschio';

  @override
  String get auth_gender_female => 'Femmina';

  @override
  String get auth_gender_other => 'Altro';

  @override
  String get creator_profile => 'Profilo creator';

  @override
  String get creator_followers => 'Follower';

  @override
  String get creator_following => 'Seguiti';

  @override
  String get creator_posts => 'Post';

  @override
  String get creator_subscribe => 'Iscriviti';

  @override
  String get creator_subscribed => 'Iscritto';

  @override
  String creator_price_per_month(String price) {
    return '$price €/mese';
  }

  @override
  String get creator_bio => 'Biografia';

  @override
  String get creator_content => 'Contenuto';

  @override
  String get creator_private_profile => 'Profilo privato';

  @override
  String get creator_subscribe_to_view => 'Iscriviti per vedere i contenuti';

  @override
  String get content_image => 'Immagine';

  @override
  String get content_video => 'Video';

  @override
  String get content_free => 'Gratuito';

  @override
  String get content_subscription => 'Abbonamento richiesto';

  @override
  String get content_payPerView => 'Pay-per-view';

  @override
  String get content_buy => 'Acquista';

  @override
  String content_price(String price) {
    return '$price €';
  }

  @override
  String get content_download => 'Scarica';

  @override
  String get content_download_authorized => 'Download autorizzato';

  @override
  String get content_request_download => 'Richiedi autorizzazione';

  @override
  String get agency_dashboard => 'Dashboard agenzia';

  @override
  String get agency_creators => 'Creator';

  @override
  String get agency_revenue => 'Ricavi';

  @override
  String get agency_analytics => 'Statistiche';

  @override
  String get agency_revenue_share => 'Ripartizione ricavi';

  @override
  String agency_default_share(String percentage) {
    return 'Quota predefinita: $percentage%';
  }

  @override
  String get subscription_active => 'Attivo';

  @override
  String get subscription_cancelled => 'Annullato';

  @override
  String get subscription_expired => 'Scaduto';

  @override
  String get subscription_pending => 'In attesa';

  @override
  String get subscription_manage => 'Gestisci abbonamento';

  @override
  String get subscription_cancel => 'Annulla abbonamento';

  @override
  String get referral_code => 'Codice referral';

  @override
  String referral_your_code(String code) {
    return 'Il tuo codice: $code';
  }

  @override
  String get referral_share => 'Condividi il mio codice';

  @override
  String get referral_earnings => 'Guadagni da referral';

  @override
  String get referral_commission_subscription => '10% sugli abbonamenti';

  @override
  String get referral_commission_purchase => '5% sugli acquisti';

  @override
  String get settings_title => 'Impostazioni';

  @override
  String get settings_profile => 'Profilo';

  @override
  String get settings_language => 'Lingua';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_notifications => 'Notifiche';

  @override
  String get settings_privacy => 'Privacy';

  @override
  String get settings_security => 'Sicurezza';

  @override
  String get settings_payment => 'Pagamento';

  @override
  String get settings_about => 'Info';

  @override
  String get error_network => 'Errore di connessione di rete';

  @override
  String get error_server => 'Errore del server';

  @override
  String get error_unauthorized => 'Non autorizzato';

  @override
  String get error_notFound => 'Risorsa non trovata';

  @override
  String get error_unknown => 'Errore sconosciuto';

  @override
  String get error_validation => 'Errore di validazione';

  @override
  String get error_email_invalid => 'Email non valida';

  @override
  String get error_password_short =>
      'La password deve contenere almeno 8 caratteri';

  @override
  String get error_passwords_dont_match => 'Le password non corrispondono';

  @override
  String get validation_required => 'Questo campo è obbligatorio';

  @override
  String get validation_email => 'Email non valida';

  @override
  String validation_min_length(int length) {
    return 'Minimo $length caratteri';
  }
}
