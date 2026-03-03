import 'package:flutter/material.dart';

class AppTheme {
  // Palette de couleurs extraite de Coolors - fond d'écran Mac
  // https://coolors.co/palette/bc0a19-50050a-d31c31-6d0611-af0918
  static const Color _warmPrimary = Color(0xFFBC0A19); // Rouge principal
  static const Color _warmSecondary = Color(0xFFD31C31); // Rouge vif
  static const Color _warmAccent = Color(0xFFAF0918); // Rouge profond
  static const Color _warmBackground =
      Color(0xFF50050A); // Fond très sombre (rouge bordeaux)
  static const Color _warmSurface =
      Color(0xFF6D0611); // Surface sombre (rouge foncé)
  static const Color _warmSurfaceVariant =
      Color(0xFF8A0A15); // Variante (entre surface et primary)
  static const Color _warmOnBackground =
      Color(0xFFFFFFFF); // Blanc pur pour meilleur contraste
  static const Color _warmOnSurface =
      Color(0xFFFFFFFF); // Blanc pur pour meilleur contraste

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme(
        brightness: Brightness.dark, // Forcer le mode sombre même pour "light"
        primary: _warmPrimary,
        onPrimary: Colors.white,
        primaryContainer: _warmSecondary,
        onPrimaryContainer: Colors.white,
        secondary: _warmAccent,
        onSecondary: Colors.white,
        secondaryContainer: const Color(0xFFB88A6B),
        onSecondaryContainer: Colors.white,
        tertiary: const Color(0xFFE8C4A0),
        onTertiary: Colors.black87,
        error: const Color(0xFFE57373),
        onError: Colors.white,
        errorContainer: const Color(0xFF8B3A3A),
        onErrorContainer: Colors.white,
        surface: _warmSurface,
        onSurface: _warmOnSurface,
        surfaceVariant: _warmSurfaceVariant,
        onSurfaceVariant: _warmOnBackground,
        outline:
            const Color(0xFF8A7A6F), // Plus clair pour meilleure visibilité
        outlineVariant: const Color(0xFF6B5D4F), // Plus clair
        shadow: Colors.black,
        scrim: Colors.black,
        inverseSurface: _warmOnSurface,
        onInverseSurface: _warmBackground,
        inversePrimary: _warmPrimary,
        surfaceTint: _warmPrimary,
      ),
      scaffoldBackgroundColor: _warmBackground,
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: Colors.white),
        displayMedium: TextStyle(color: Colors.white),
        displaySmall: TextStyle(color: Colors.white),
        headlineLarge: TextStyle(color: Colors.white),
        headlineMedium: TextStyle(color: Colors.white),
        headlineSmall: TextStyle(color: Colors.white),
        titleLarge: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
        titleSmall: TextStyle(color: Colors.white),
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white),
        labelLarge: TextStyle(color: Colors.white),
        labelMedium: TextStyle(color: Colors.white),
        labelSmall: TextStyle(color: Colors.white),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: _warmSurface,
        foregroundColor: _warmOnSurface,
        iconTheme: IconThemeData(color: _warmOnSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: _warmSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _warmSurfaceVariant,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        labelStyle: TextStyle(color: Colors.white),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmSurfaceVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmSurfaceVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmPrimary, width: 2),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: _warmPrimary,
        selectionColor: _warmPrimary.withOpacity(0.3),
        selectionHandleColor: _warmPrimary,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _warmSurface,
        selectedItemColor: _warmPrimary,
        unselectedItemColor: Colors.white.withOpacity(0.7),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: _warmSurface,
        scrimColor: Colors.black.withOpacity(0.5),
      ),
      dividerTheme: DividerThemeData(
        color: _warmSurfaceVariant,
        thickness: 1,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: _warmPrimary,
        onPrimary: Colors.white,
        primaryContainer: _warmSecondary,
        onPrimaryContainer: Colors.white,
        secondary: _warmAccent,
        onSecondary: Colors.white,
        secondaryContainer: const Color(0xFFB88A6B),
        onSecondaryContainer: Colors.white,
        tertiary: const Color(0xFFE8C4A0),
        onTertiary: Colors.black87,
        error: const Color(0xFFE57373),
        onError: Colors.white,
        errorContainer: const Color(0xFF8B3A3A),
        onErrorContainer: Colors.white,
        surface: _warmSurface,
        onSurface: _warmOnSurface,
        surfaceVariant: _warmSurfaceVariant,
        onSurfaceVariant: _warmOnBackground,
        outline:
            const Color(0xFF8A7A6F), // Plus clair pour meilleure visibilité
        outlineVariant: const Color(0xFF6B5D4F), // Plus clair
        shadow: Colors.black,
        scrim: Colors.black,
        inverseSurface: _warmOnSurface,
        onInverseSurface: _warmBackground,
        inversePrimary: _warmPrimary,
        surfaceTint: _warmPrimary,
      ),
      scaffoldBackgroundColor: _warmBackground,
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: Colors.white),
        displayMedium: TextStyle(color: Colors.white),
        displaySmall: TextStyle(color: Colors.white),
        headlineLarge: TextStyle(color: Colors.white),
        headlineMedium: TextStyle(color: Colors.white),
        headlineSmall: TextStyle(color: Colors.white),
        titleLarge: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
        titleSmall: TextStyle(color: Colors.white),
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white),
        labelLarge: TextStyle(color: Colors.white),
        labelMedium: TextStyle(color: Colors.white),
        labelSmall: TextStyle(color: Colors.white),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: _warmSurface,
        foregroundColor: _warmOnSurface,
        iconTheme: IconThemeData(color: _warmOnSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: _warmSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _warmSurfaceVariant,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        labelStyle: TextStyle(color: Colors.white),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmSurfaceVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmSurfaceVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _warmPrimary, width: 2),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: _warmPrimary,
        selectionColor: _warmPrimary.withOpacity(0.3),
        selectionHandleColor: _warmPrimary,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _warmSurface,
        selectedItemColor: _warmPrimary,
        unselectedItemColor: Colors.white.withOpacity(0.7),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: _warmSurface,
        scrimColor: Colors.black.withOpacity(0.5),
      ),
      dividerTheme: DividerThemeData(
        color: _warmSurfaceVariant,
        thickness: 1,
      ),
    );
  }
}
