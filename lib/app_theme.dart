import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// MediGuard color palette (from health-wallet.jsx)
class AppColors {
  static const Color bg = Color(0xFFF0F2F8);
  static const Color card = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF1E3A5F);
  static const Color primaryLight = Color(0xFFE8EDF4);
  static const Color primaryDark = Color(0xFF152B47);
  static const Color accent = Color(0xFFFF6B35);
  static const Color accentLight = Color(0xFFFFF0E8);
  static const Color green = Color(0xFF0D6E4F);
  static const Color greenLight = Color(0xFFE8F5EF);
  static const Color danger = Color(0xFFE63946);
  static const Color dangerLight = Color(0xFFFDE8EA);
  static const Color text = Color(0xFF1A1D21);
  static const Color sub = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleLight = Color(0xFFF3EEFF);
  static const Color blue = Color(0xFF2563EB);
  static const Color blueLight = Color(0xFFEBF2FF);
  static const Color gold = Color(0xFFD97706);
  static const Color goldLight = Color(0xFFFEF3C7);
  static const Color lightGrey = Color(0xFFF5F5F5);
}

class AppSpacing {
  static const double xs = 4, sm = 8, md = 12, lg = 16, xl = 20, xxl = 24;
}

class AppRadius {
  static const double sm = 8, md = 12, lg = 16, xl = 20, pill = 24;
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        surface: AppColors.bg,
        onSurface: AppColors.text,
        secondary: AppColors.green,
        error: AppColors.danger,
      ),
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.text,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppColors.text,
        ),
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
