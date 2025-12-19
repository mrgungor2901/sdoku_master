import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppPalette {
  ocean,
  forest,
  sunset,
  night,
  space,
  retro,

  paper,
  highContrast,
}

class AppTheme {
  static ThemeData getTheme(AppPalette palette) {
    final colorScheme = _getColorScheme(palette);
    
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      /*
      cardTheme: CardTheme(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      */
    );
  }

  static ColorScheme _getColorScheme(AppPalette palette) {
    switch (palette) {
      case AppPalette.ocean:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF006994), // Ocean Blue
          brightness: Brightness.light,
          surface: const Color(0xFFF0F7FA),
        );
      case AppPalette.forest:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32), // Forest Green
          brightness: Brightness.light,
          surface: const Color(0xFFF1F8E9),
        );
      case AppPalette.sunset:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFFE65100), // Sunset Orange
          brightness: Brightness.light,
          surface: const Color(0xFFFFF3E0),
        );
      case AppPalette.night:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF6200EA), // Deep Purple
          brightness: Brightness.dark,
          surface: const Color(0xFF000000), // Pure Black for OLED
        );
      case AppPalette.space:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF00E5FF), // Cyan Accent
          brightness: Brightness.dark,
          surface: const Color(0xFF000000), // Pure Black for OLED
        );
      case AppPalette.retro:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF795548), // Brown
          brightness: Brightness.light,
          surface: const Color(0xFFF5F5DC), // Beige
        );
      case AppPalette.paper:
        return ColorScheme.fromSeed(
          seedColor: const Color(0xFF37474F), // Blue Grey 800
          brightness: Brightness.light,
          surface: const Color(0xFFFFFFFF),
        );
      case AppPalette.highContrast:
        return const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF000000),
          onPrimary: Color(0xFFFFFFFF),
          secondary: Color(0xFF000000),
          onSecondary: Color(0xFFFFFFFF),
          error: Color(0xFFB00020),
          onError: Color(0xFFFFFFFF),
          surface: Color(0xFFFFFFFF),
          onSurface: Color(0xFF000000),
          outline: Color(0xFF000000),
        );
    }
  }
  
  static String getPaletteName(AppPalette palette) {
    switch (palette) {
      case AppPalette.ocean:
        return 'Okyanus';
      case AppPalette.forest:
        return 'Orman';
      case AppPalette.sunset:
        return 'Gün Batımı';
      case AppPalette.night:
        return 'Gece';
      case AppPalette.space:
        return 'Uzay';
      case AppPalette.retro:
        return 'Retro';
      case AppPalette.paper:
        return 'Kağıt';
      case AppPalette.highContrast:
        return 'Yüksek Karşıtlık';
    }
  }
  
  static IconData getPaletteIcon(AppPalette palette) {
    switch (palette) {
      case AppPalette.ocean:
        return Icons.water_drop_outlined;
      case AppPalette.forest:
        return Icons.forest_outlined;
      case AppPalette.sunset:
        return Icons.wb_sunny_outlined;
      case AppPalette.night:
        return Icons.nightlight_round;
      case AppPalette.space:
        return Icons.rocket_launch_outlined;
      case AppPalette.retro:
        return Icons.gamepad_outlined;
      case AppPalette.paper:
        return Icons.article_outlined;
      case AppPalette.highContrast:
        return Icons.contrast;
    }
  }
}
