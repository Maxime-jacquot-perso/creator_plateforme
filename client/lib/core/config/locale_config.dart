import 'package:flutter/material.dart';

/// Configuration des locales supportées par l'application
class LocaleConfig {
  LocaleConfig._();

  /// Locales supportées (correspondant à l'enum Language du backend)
  static const List<Locale> supportedLocales = [
    Locale('fr', 'FR'), // Français (par défaut)
    Locale('en', 'US'), // Anglais
    Locale('es', 'ES'), // Espagnol
    Locale('de', 'DE'), // Allemand
    Locale('it', 'IT'), // Italien
  ];

  /// Locale par défaut
  static const Locale defaultLocale = Locale('fr', 'FR');

  /// Mapping des codes de langue vers les locales
  static final Map<String, Locale> languageCodeToLocale = {
    'FR': const Locale('fr', 'FR'),
    'EN': const Locale('en', 'US'),
    'ES': const Locale('es', 'ES'),
    'DE': const Locale('de', 'DE'),
    'IT': const Locale('it', 'IT'),
  };

  /// Mapping des locales vers les codes de langue (pour le backend)
  static final Map<String, String> localeToLanguageCode = {
    'fr_FR': 'FR',
    'en_US': 'EN',
    'es_ES': 'ES',
    'de_DE': 'DE',
    'it_IT': 'IT',
  };

  /// Noms des langues pour l'affichage
  static final Map<String, String> languageNames = {
    'FR': 'Français',
    'EN': 'English',
    'ES': 'Español',
    'DE': 'Deutsch',
    'IT': 'Italiano',
  };

  /// Convertit un code de langue backend en Locale Flutter
  static Locale getLocaleFromLanguageCode(String languageCode) {
    return languageCodeToLocale[languageCode] ?? defaultLocale;
  }

  /// Convertit une Locale Flutter en code de langue backend
  static String getLanguageCodeFromLocale(Locale locale) {
    final key = '${locale.languageCode}_${locale.countryCode}';
    return localeToLanguageCode[key] ?? 'FR';
  }

  /// Vérifie si une locale est supportée
  static bool isLocaleSupported(Locale locale) {
    return supportedLocales.any(
      (supportedLocale) =>
          supportedLocale.languageCode == locale.languageCode &&
          supportedLocale.countryCode == locale.countryCode,
    );
  }
}
