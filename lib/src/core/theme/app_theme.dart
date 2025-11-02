import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/src/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.sora(fontSize: 32, fontWeight: FontWeight.w700, color: textPrimary),
      headlineMedium: GoogleFonts.sora(fontSize: 24, fontWeight: FontWeight.w600, color: textPrimary),
      titleMedium: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w500, color: textPrimary),
      bodyMedium: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w400, color: textSecondary),
      labelLarge: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
    );

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: brandStart,
        primary: brandStart,
        secondary: brandEnd,
        surface: surface,
        onSurface: textPrimary,
        error: danger,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        titleTextStyle: GoogleFonts.sora(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
        // AppBarTheme does not support `flexibleSpace`. To use a gradient AppBar,
        // set `flexibleSpace` directly on individual `AppBar` widgets where needed.
        // Here we set a simple solid background to keep the global theme valid.
        backgroundColor: brandStart,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: brandStart,
          foregroundColor: Colors.white,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    // TODO: Implementar um tema escuro que corresponda à identidade visual.
    // Por enquanto, usaremos uma variação do tema claro.
    return lightTheme.copyWith(
      scaffoldBackgroundColor: const Color(0xFF121212),
      colorScheme: ColorScheme.fromSeed(
        seedColor: brandStart,
        brightness: Brightness.dark,
        primary: brandStart,
        secondary: brandEnd,
        surface: const Color(0xFF1E1E1E),
        onSurface: Colors.white,
        error: danger,
      ),
      textTheme: lightTheme.textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
    );
  }
}
