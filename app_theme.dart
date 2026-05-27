// lib/core/theme/app_theme.dart
// Define o tema visual do aplicativo: roxo escuro + preto, Material Design 3

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Paleta principal ──────────────────────────────────────────────────────
  static const Color primary       = Color(0xFF7B2FBE); // roxo vibrante
  static const Color primaryDark   = Color(0xFF4A0E8F); // roxo escuro
  static const Color secondary     = Color(0xFFE040FB); // lilás accent
  static const Color surface       = Color(0xFF12101A); // quase preto
  static const Color surfaceVar    = Color(0xFF1E1A2E); // card background
  static const Color surfaceCard   = Color(0xFF252035); // card secundário
  static const Color onSurface     = Color(0xFFF0EEFF); // texto principal
  static const Color onSurfaceSub  = Color(0xFF9E97C0); // texto secundário
  static const Color error         = Color(0xFFFF5252);
  static const Color success       = Color(0xFF69F0AE);
  static const Color warning       = Color(0xFFFFD740);

  // ── Gradientes ────────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [surfaceVar, surfaceCard],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── ThemeData completo ────────────────────────────────────────────────────
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        primaryContainer: primaryDark,
        secondary: secondary,
        surface: surface,
        error: error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: onSurface,
      ),

      // ── Tipografia ──────────────────────────────────────────────────────
      textTheme: GoogleFonts.plusJakartaSansTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            color: onSurface, fontSize: 57, fontWeight: FontWeight.w700,
          ),
          headlineLarge: TextStyle(
            color: onSurface, fontSize: 32, fontWeight: FontWeight.w700,
          ),
          headlineMedium: TextStyle(
            color: onSurface, fontSize: 24, fontWeight: FontWeight.w600,
          ),
          headlineSmall: TextStyle(
            color: onSurface, fontSize: 20, fontWeight: FontWeight.w600,
          ),
          titleLarge: TextStyle(
            color: onSurface, fontSize: 18, fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle(
            color: onSurface, fontSize: 16, fontWeight: FontWeight.w500,
          ),
          bodyLarge: TextStyle(
            color: onSurface, fontSize: 16, fontWeight: FontWeight.w400,
          ),
          bodyMedium: TextStyle(
            color: onSurfaceSub, fontSize: 14, fontWeight: FontWeight.w400,
          ),
          labelLarge: TextStyle(
            color: onSurface, fontSize: 14, fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // ── AppBar ──────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: primary.withOpacity(0.3),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: onSurface, fontSize: 20, fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: onSurface),
      ),

      // ── BottomNavBar ────────────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceVar,
        indicatorColor: primary.withOpacity(0.25),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: secondary, size: 24);
          }
          return const IconThemeData(color: onSurfaceSub, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              color: secondary, fontSize: 12, fontWeight: FontWeight.w600,
            );
          }
          return GoogleFonts.plusJakartaSans(
            color: onSurfaceSub, fontSize: 11,
          );
        }),
      ),

      // ── Cards ───────────────────────────────────────────────────────────
      cardTheme: CardTheme(
        color: surfaceVar,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: primary.withOpacity(0.15), width: 1),
        ),
      ),

      // ── Botões ──────────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.3,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: const BorderSide(color: primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // ── Inputs ──────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceCard,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary.withOpacity(0.2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary.withOpacity(0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: error),
        ),
        labelStyle: const TextStyle(color: onSurfaceSub),
        hintStyle: TextStyle(color: onSurfaceSub.withOpacity(0.6)),
      ),

      // ── Chips ───────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: surfaceCard,
        selectedColor: primary.withOpacity(0.3),
        labelStyle: const TextStyle(color: onSurface, fontSize: 12),
        side: BorderSide(color: primary.withOpacity(0.2)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      // ── SnackBar ────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceCard,
        contentTextStyle: const TextStyle(color: onSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),

      // ── Divider ─────────────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: primary.withOpacity(0.15),
        thickness: 1,
        space: 1,
      ),
    );
  }
}
