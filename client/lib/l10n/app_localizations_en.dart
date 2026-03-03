// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Creator Platform';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_save => 'Save';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_edit => 'Edit';

  @override
  String get common_confirm => 'Confirm';

  @override
  String get common_loading => 'Loading...';

  @override
  String get common_error => 'Error';

  @override
  String get common_success => 'Success';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_back => 'Back';

  @override
  String get common_next => 'Next';

  @override
  String get common_done => 'Done';

  @override
  String get common_search => 'Search';

  @override
  String get auth_login => 'Login';

  @override
  String get auth_register => 'Register';

  @override
  String get auth_logout => 'Logout';

  @override
  String get auth_email => 'Email';

  @override
  String get auth_password => 'Password';

  @override
  String get auth_confirmPassword => 'Confirm password';

  @override
  String get auth_forgotPassword => 'Forgot password?';

  @override
  String get auth_dontHaveAccount => 'Don\'t have an account?';

  @override
  String get auth_alreadyHaveAccount => 'Already have an account?';

  @override
  String get auth_signIn => 'Sign in';

  @override
  String get auth_signUp => 'Sign up';

  @override
  String get auth_firstName => 'First name';

  @override
  String get auth_lastName => 'Last name';

  @override
  String get auth_username => 'Username';

  @override
  String get auth_birthDate => 'Date of birth';

  @override
  String get auth_phoneNumber => 'Phone number';

  @override
  String get auth_address => 'Address';

  @override
  String get auth_city => 'City';

  @override
  String get auth_country => 'Country';

  @override
  String get auth_postalCode => 'Postal code';

  @override
  String get auth_gender => 'Gender';

  @override
  String get auth_gender_male => 'Male';

  @override
  String get auth_gender_female => 'Female';

  @override
  String get auth_gender_other => 'Other';

  @override
  String get creator_profile => 'Creator profile';

  @override
  String get creator_followers => 'Followers';

  @override
  String get creator_following => 'Following';

  @override
  String get creator_posts => 'Posts';

  @override
  String get creator_subscribe => 'Subscribe';

  @override
  String get creator_subscribed => 'Subscribed';

  @override
  String creator_price_per_month(String price) {
    return '$price €/month';
  }

  @override
  String get creator_bio => 'Bio';

  @override
  String get creator_content => 'Content';

  @override
  String get creator_private_profile => 'Private profile';

  @override
  String get creator_subscribe_to_view => 'Subscribe to view content';

  @override
  String get content_image => 'Image';

  @override
  String get content_video => 'Video';

  @override
  String get content_free => 'Free';

  @override
  String get content_subscription => 'Subscription required';

  @override
  String get content_payPerView => 'Pay per view';

  @override
  String get content_buy => 'Buy';

  @override
  String content_price(String price) {
    return '$price €';
  }

  @override
  String get content_download => 'Download';

  @override
  String get content_download_authorized => 'Download authorized';

  @override
  String get content_request_download => 'Request authorization';

  @override
  String get agency_dashboard => 'Agency dashboard';

  @override
  String get agency_creators => 'Creators';

  @override
  String get agency_revenue => 'Revenue';

  @override
  String get agency_analytics => 'Analytics';

  @override
  String get agency_revenue_share => 'Revenue share';

  @override
  String agency_default_share(String percentage) {
    return 'Default share: $percentage%';
  }

  @override
  String get subscription_active => 'Active';

  @override
  String get subscription_cancelled => 'Cancelled';

  @override
  String get subscription_expired => 'Expired';

  @override
  String get subscription_pending => 'Pending';

  @override
  String get subscription_manage => 'Manage subscription';

  @override
  String get subscription_cancel => 'Cancel subscription';

  @override
  String get referral_code => 'Referral code';

  @override
  String referral_your_code(String code) {
    return 'Your code: $code';
  }

  @override
  String get referral_share => 'Share my code';

  @override
  String get referral_earnings => 'Referral earnings';

  @override
  String get referral_commission_subscription => '10% on subscriptions';

  @override
  String get referral_commission_purchase => '5% on purchases';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_profile => 'Profile';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_theme => 'Theme';

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_privacy => 'Privacy';

  @override
  String get settings_security => 'Security';

  @override
  String get settings_payment => 'Payment';

  @override
  String get settings_about => 'About';

  @override
  String get error_network => 'Network connection error';

  @override
  String get error_server => 'Server error';

  @override
  String get error_unauthorized => 'Unauthorized';

  @override
  String get error_notFound => 'Resource not found';

  @override
  String get error_unknown => 'Unknown error';

  @override
  String get error_validation => 'Validation error';

  @override
  String get error_email_invalid => 'Invalid email';

  @override
  String get error_password_short => 'Password must be at least 8 characters';

  @override
  String get error_passwords_dont_match => 'Passwords do not match';

  @override
  String get validation_required => 'This field is required';

  @override
  String get validation_email => 'Invalid email';

  @override
  String validation_min_length(int length) {
    return 'Minimum $length characters';
  }
}
