import 'package:flutter/material.dart';

/// Design tokens for the Winha (وينها) mobile application.
/// Lighter olive + near-white ivory palette inspired by the brand reference.
class WinhaColors {
  WinhaColors._();

  // Brand & surface swatches
  static const Color primaryOlive = Color(0xFF5D6A3B);
  static const Color oliveLight = Color(0xFF7A8A54);
  static const Color sandAccent = Color(0xFFDCC9A1);
  static const Color warmCreamBg = Color(0xFFF8F6EE);
  static const Color lightCardSurface = Color(0xFFFFFFFF);
  static const Color deepOliveDark = Color(0xFF2B311A);

  // Extended palette for hierarchy and contrast
  static const Color darkCardSurface = Color(0xFF363D22);
  static const Color darkElevatedSurface = Color(0xFF414A2A);
  static const Color lightTextPrimary = Color(0xFF2B311A);
  static const Color lightTextSecondary = Color(0xFF666D4E);
  static const Color darkTextPrimary = Color(0xFFF8F6EE);
  static const Color darkTextSecondary = Color(0xFFDCC9A1);

  static const Color lightBorder = Color(0xFFE6E0CE);
  static const Color darkBorder = Color(0xFF4F5833);

  // Semantic status colors (contrast-checked for light & dark surfaces)
  static const Color successLight = Color(0xFF2E6B3E);
  static const Color successDark = Color(0xFF7FD193);
  static const Color warningLight = Color(0xFF9E6614);
  static const Color warningDark = Color(0xFFF3BA60);
  static const Color errorLight = Color(0xFFB3322A);
  static const Color errorDark = Color(0xFFF28B82);
  static const Color infoLight = Color(0xFF355C7D);
  static const Color infoDark = Color(0xFF93C5FD);
}

class WinhaSpacing {
  WinhaSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
}

class WinhaRadii {
  WinhaRadii._();

  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;
  static const double pill = 999;
}

class WinhaTheme {
  WinhaTheme._();

  static const String fontFamily = 'Cairo';

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return TextTheme(
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.35,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.35,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primary,
        height: 1.4,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: primary,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: secondary,
        height: 1.45,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: primary,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: secondary,
      ),
    );
  }

  static ThemeData light() {
    final textTheme = _buildTextTheme(
      WinhaColors.lightTextPrimary,
      WinhaColors.lightTextSecondary,
    );

    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: WinhaColors.primaryOlive,
      onPrimary: WinhaColors.lightCardSurface,
      secondary: WinhaColors.sandAccent,
      onSecondary: WinhaColors.deepOliveDark,
      error: WinhaColors.errorLight,
      onError: Colors.white,
      surface: WinhaColors.lightCardSurface,
      onSurface: WinhaColors.lightTextPrimary,
      surfaceContainerHighest: WinhaColors.warmCreamBg,
      outline: WinhaColors.lightBorder,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: WinhaColors.warmCreamBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: WinhaColors.warmCreamBg,
        foregroundColor: WinhaColors.lightTextPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: WinhaColors.lightCardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.lg),
          side: const BorderSide(color: WinhaColors.lightBorder),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WinhaColors.lightCardSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: WinhaSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.primaryOlive, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.errorLight),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: WinhaColors.lightCardSurface,
        indicatorColor: WinhaColors.sandAccent.withValues(alpha: 0.45),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? WinhaColors.primaryOlive
                : WinhaColors.lightTextSecondary,
          );
        }),
      ),
    );
  }

  static ThemeData dark() {
    final textTheme = _buildTextTheme(
      WinhaColors.darkTextPrimary,
      WinhaColors.darkTextSecondary,
    );

    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: WinhaColors.sandAccent,
      onPrimary: WinhaColors.deepOliveDark,
      secondary: WinhaColors.oliveLight,
      onSecondary: WinhaColors.lightCardSurface,
      error: WinhaColors.errorDark,
      onError: WinhaColors.deepOliveDark,
      surface: WinhaColors.darkCardSurface,
      onSurface: WinhaColors.darkTextPrimary,
      surfaceContainerHighest: WinhaColors.darkElevatedSurface,
      outline: WinhaColors.darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: WinhaColors.deepOliveDark,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: WinhaColors.deepOliveDark,
        foregroundColor: WinhaColors.darkTextPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: WinhaColors.darkCardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.lg),
          side: const BorderSide(color: WinhaColors.darkBorder),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WinhaColors.darkCardSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: WinhaSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.sandAccent, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WinhaRadii.md),
          borderSide: const BorderSide(color: WinhaColors.errorDark),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: WinhaColors.darkCardSurface,
        indicatorColor: WinhaColors.primaryOlive,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? WinhaColors.sandAccent
                : WinhaColors.darkTextSecondary,
          );
        }),
      ),
    );
  }
}
