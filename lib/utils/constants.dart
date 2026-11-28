import 'package:flutter/material.dart';

/// App-wide constants and colors.
///
/// Palette: a calm clinical teal on warm neutrals. Health categories keep one
/// distinct, slightly muted hue each so charts and cards stay readable.
class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF0F766E);
  static const Color primaryDark = Color(0xFF0B5750);

  // Light theme colors
  static const Color background = Color(0xFFF6F5F1);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1B2524);
  static const Color textSecondary = Color(0xFF58655F);
  static const Color outline = Color(0xFFE2E0D8);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF0E1514);
  static const Color darkCardBackground = Color(0xFF16201F);
  static const Color darkTextPrimary = Color(0xFFE6ECEA);
  static const Color darkTextSecondary = Color(0xFFA2B0AC);
  static const Color darkSurface = Color(0xFF1F2B2A);
  static const Color darkOutline = Color(0xFF2B3837);

  // Health card colors
  static const Color waterColor = Color(0xFF2F6FA8);
  static const Color pillsColor = Color(0xFFB7791F);
  static const Color activityColor = Color(0xFFC2543E);
  static const Color carbsColor = Color(0xFFB2456E);
  static const Color insulinColor = Color(0xFF6B5BA6);

  // Chart colors
  static const Color beforeMealColor = Color(0xFF0F766E);
  static const Color afterMealColor = Color(0xFF2F6FA8);
}

class AppSpacing {
  static const double screenPadding = 20.0;
  static const double cardPadding = 10.0;
  static const double gridSpacing = 12.0;
  static const double sectionSpacing = 24.0;
}

class AppTextStyles {
  static const TextStyle greeting = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionHeader = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.grey,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
}

/// App themes for light and dark mode, built from one shared recipe.
class AppThemes {
  static ThemeData lightTheme = _build(Brightness.light);
  static ThemeData darkTheme = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final text = dark ? AppColors.darkTextPrimary : AppColors.textPrimary;
    final muted = dark ? AppColors.darkTextSecondary : AppColors.textSecondary;
    final card = dark ? AppColors.darkCardBackground : AppColors.cardBackground;
    final outline = dark ? AppColors.darkOutline : AppColors.outline;
    final field = dark ? AppColors.darkSurface : const Color(0xFFEFEDE6);

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ).copyWith(
      primary: dark ? const Color(0xFF2DB3A5) : AppColors.primary,
      onPrimary: dark ? const Color(0xFF04201D) : Colors.white,
      surface: card,
      outline: outline,
    );

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      primaryColor: scheme.primary,
      scaffoldBackgroundColor:
          dark ? AppColors.darkBackground : AppColors.background,
      cardColor: card,
      useMaterial3: true,
      fontFamily: 'Inter',
      dividerColor: outline,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: text),
        titleTextStyle: TextStyle(
          color: text,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          fontFamily: 'Inter',
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: outline),
        ),
      ),
      textTheme: TextTheme(
        headlineSmall: TextStyle(
            color: text, fontWeight: FontWeight.w700, letterSpacing: -0.4),
        titleLarge: TextStyle(
            color: text, fontWeight: FontWeight.w700, letterSpacing: -0.3),
        titleMedium: TextStyle(color: text, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: muted, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: text, height: 1.4),
        bodyMedium: TextStyle(color: text, height: 1.4),
        bodySmall: TextStyle(color: muted, height: 1.35),
      ),
      iconTheme: IconThemeData(color: text),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: field,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: border(Colors.transparent),
        enabledBorder: border(Colors.transparent),
        focusedBorder: border(scheme.primary, 2),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, 2),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          minimumSize: const Size(64, 52),
          textStyle: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Inter'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: card,
        selectedItemColor: scheme.primary,
        unselectedItemColor: muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
