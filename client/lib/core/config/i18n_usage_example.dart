// Exemple d'utilisation de l'i18n dans l'application
//
// Ce fichier montre comment utiliser les traductions dans différents contextes

import 'package:flutter/material.dart';
import 'package:creator_platform/core/config/l10n_helper.dart';

class I18nUsageExampleWidget extends StatelessWidget {
  const I18nUsageExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Méthode 1 : Utiliser l'extension context.l10n (RECOMMANDÉE)
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        // Traduction simple
        title: Text(l10n.appName),
      ),
      body: Column(
        children: [
          // Traduction simple
          Text(l10n.auth_login),

          // Traduction avec paramètre
          Text(l10n.creator_price_per_month('29.99')),
          Text(l10n.referral_your_code('ABC123')),

          // Traduction avec paramètre int
          Text(l10n.validation_min_length(8)),

          // Boutons avec traductions
          ElevatedButton(
            onPressed: () {},
            child: Text(l10n.common_save),
          ),

          ElevatedButton(
            onPressed: () {},
            child: Text(l10n.common_cancel),
          ),

          // Obtenir la locale actuelle
          Text('Current locale: ${context.currentLocale}'),
          Text('Language code: ${context.languageCode}'),
        ],
      ),
    );
  }
}

// Exemple : Utiliser les traductions hors du contexte d'un Widget
class I18nUsageInService {
  // Si vous avez besoin d'une traduction hors d'un Widget,
  // passez le BuildContext en paramètre
  String getGreeting(BuildContext context) {
    final l10n = context.l10n;
    return l10n.auth_login;
  }

  // OU stockez les traductions nécessaires lors de l'initialisation
  late final String loginText;

  void initialize(BuildContext context) {
    loginText = context.l10n.auth_login;
  }
}

// Exemple : Changer la langue de l'application
// Pour changer la langue, vous devrez créer un LocaleBloc/Cubit
// qui gère la locale courante et la persiste dans SharedPreferences/Hive
/*
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(LocaleConfig.defaultLocale);

  Future<void> changeLocale(String languageCode) async {
    final locale = LocaleConfig.getLocaleFromLanguageCode(languageCode);
    emit(locale);
    // Sauvegarder dans SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode);
  }

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('language_code') ?? 'FR';
    final locale = LocaleConfig.getLocaleFromLanguageCode(languageCode);
    emit(locale);
  }
}

// Dans main.dart, ajouter :
// locale: state.locale, (depuis le LocaleCubit)
// localeResolutionCallback: ...
*/
