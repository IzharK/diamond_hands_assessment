import 'package:flutter/material.dart';

abstract final class AppTheme {

  static const Color primary = Color(0xFF4C9EFF);

  static const Color scaffoldBackground = Color(0xFF0D1117);

  static const Color surface = Color(0xFF161B22);

  static const Color surfaceElevated = Color(0xFF21262D);

  static const Color divider = Color(0xFF30363D);

  static const Color textPrimary = Color(0xFFE6EDF3);

  static const Color textSecondary = Color(0xFF8B949E);

  static const Color gain = Color(0xFF3FB950);

  static const Color loss = Color(0xFFF85149);

  static const Color gainBackground = Color(0xFF1A3326);

  static const Color lossBackground = Color(0xFF3D1A1A);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: scaffoldBackground,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        surface: surface,
        onSurface: textPrimary,
        secondary: Color(0xFF58A6FF),
        error: loss,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: const DividerThemeData(
        color: divider,
        thickness: 1,
        space: 0,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          fontSize: 20,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
        titleSmall: TextStyle(
          color: textSecondary,
          fontWeight: FontWeight.w400,
          fontSize: 13,
        ),
        bodyMedium: TextStyle(color: textPrimary, fontSize: 14),
        bodySmall: TextStyle(color: textSecondary, fontSize: 12),
        labelSmall: TextStyle(
          color: textSecondary,
          fontSize: 11,
          letterSpacing: 0.5,
        ),
      ),
      iconTheme: const IconThemeData(color: textSecondary),
      splashColor: Colors.transparent,
      highlightColor: Colors.white.withValues(alpha: 0.04),
    );
  }
}
