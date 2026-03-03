import 'package:flutter/material.dart';
import 'package:creator_platform/l10n/app_localizations.dart';

/// Helper pour accéder facilement aux traductions
///
/// Utilisation dans un Widget:
/// ```dart
/// final l10n = context.l10n;
/// Text(l10n.auth_login)
/// ```
extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Helper pour obtenir la locale actuelle
extension LocaleExtension on BuildContext {
  Locale get currentLocale => Localizations.localeOf(this);

  String get languageCode => currentLocale.languageCode;
}
