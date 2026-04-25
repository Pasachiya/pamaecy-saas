import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─── Colour System ──────────────────────────────────────────────
class AppColors {
  // Patient palette — Emerald
  static const Color patientPrimary   = Color(0xFF065F46);
  static const Color patientMid       = Color(0xFF059669);
  static const Color patientLight     = Color(0xFF34D399);
  static const Color patientSurface   = Color(0xFFF0FDF4);
  static const Color patientGradient1 = Color(0xFF064E3B);
  static const Color patientGradient2 = Color(0xFF0D9488);

  // Admin palette — Deep Navy
  static const Color adminPrimary   = Color(0xFF1E3A8A);
  static const Color adminMid       = Color(0xFF2563EB);
  static const Color adminLight     = Color(0xFF60A5FA);
  static const Color adminSurface   = Color(0xFFEFF6FF);
  static const Color adminGradient1 = Color(0xFF1E3A8A);
  static const Color adminGradient2 = Color(0xFF0891B2);

  // Staff palette — Rich Violet
  static const Color staffPrimary   = Color(0xFF4C1D95);
  static const Color staffMid       = Color(0xFF7C3AED);
  static const Color staffLight     = Color(0xFFA78BFA);
  static const Color staffSurface   = Color(0xFFF5F3FF);
  static const Color staffGradient1 = Color(0xFF4C1D95);
  static const Color staffGradient2 = Color(0xFFBE185D);

  // Global
  static const Color background    = Color(0xFFF8F9FC);
  static const Color surface       = Color(0xFFFFFFFF);
  static const Color textPrimary   = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textHint      = Color(0xFFCBD5E1);
  static const Color divider       = Color(0xFFE2E8F0);
  static const Color gold          = Color(0xFFF59E0B);
  static const Color goldLight     = Color(0xFFFEF3C7);

  // Status colours
  static const Color statusPending   = Color(0xFFF59E0B);
  static const Color statusAccepted  = Color(0xFF3B82F6);
  static const Color statusReady     = Color(0xFF10B981);
  static const Color statusCompleted = Color(0xFF6B7280);
  static const Color statusRejected  = Color(0xFFEF4444);

  // Package status
  static const Color trial    = Color(0xFFF59E0B);
  static const Color active   = Color(0xFF10B981);
  static const Color inactive = Color(0xFFEF4444);
}

// ─── Gradient Helpers ───────────────────────────────────────────
LinearGradient patientGradient() => const LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.patientGradient1, AppColors.patientGradient2],
);

LinearGradient adminGradient() => const LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.adminGradient1, AppColors.adminGradient2],
);

LinearGradient staffGradient() => const LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.staffGradient1, AppColors.staffGradient2],
);

LinearGradient goldGradient() => const LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
);

// ─── Typography ─────────────────────────────────────────────────
class AppText {
  static TextStyle heading1(Color? color) => GoogleFonts.sora(
    fontSize: 28, fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary, height: 1.2,
  );
  static TextStyle heading2(Color? color) => GoogleFonts.sora(
    fontSize: 22, fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimary,
  );
  static TextStyle heading3(Color? color) => GoogleFonts.sora(
    fontSize: 18, fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimary,
  );
  static TextStyle body(Color? color) => GoogleFonts.dmSans(
    fontSize: 14, fontWeight: FontWeight.w400,
    color: color ?? AppColors.textSecondary,
  );
  static TextStyle bodyMedium(Color? color) => GoogleFonts.dmSans(
    fontSize: 14, fontWeight: FontWeight.w500,
    color: color ?? AppColors.textPrimary,
  );
  static TextStyle caption(Color? color) => GoogleFonts.dmSans(
    fontSize: 12, fontWeight: FontWeight.w400,
    color: color ?? AppColors.textSecondary,
  );
  static TextStyle label(Color? color) => GoogleFonts.dmSans(
    fontSize: 12, fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimary, letterSpacing: 0.5,
  );
  static TextStyle button(Color? color) => GoogleFonts.sora(
    fontSize: 15, fontWeight: FontWeight.w600,
    color: color ?? Colors.white, letterSpacing: 0.3,
  );
  static TextStyle stat(Color? color) => GoogleFonts.sora(
    fontSize: 26, fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
  );
}

// ─── Decoration Helpers ─────────────────────────────────────────
class AppDecoration {
  static BoxDecoration card({Color? borderColor}) => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: borderColor ?? AppColors.divider, width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.06),
        blurRadius: 12, offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration gradientCard(List<Color> colors) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft, end: Alignment.bottomRight,
      colors: colors,
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: colors.first.withOpacity(0.35),
        blurRadius: 20, offset: const Offset(0, 8),
      ),
    ],
  );

  static InputDecoration inputField({required String hint, IconData? icon, Widget? suffix}) => InputDecoration(
    hintText: hint,
    hintStyle: GoogleFonts.dmSans(color: AppColors.textHint, fontSize: 14),
    prefixIcon: icon != null ? Icon(icon, color: AppColors.textSecondary, size: 20) : null,
    suffixIcon: suffix,
    filled: true,
    fillColor: const Color(0xFFF8FAFC),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.divider),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.divider),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.patientMid, width: 2),
    ),
  );
}

// ─── Material Theme ─────────────────────────────────────────────
ThemeData appTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.patientMid),
  textTheme: GoogleFonts.dmSansTextTheme(),
  appBarTheme: AppBarTheme(
    elevation: 0,
    backgroundColor: Colors.transparent,
    titleTextStyle: GoogleFonts.sora(
      fontSize: 18, fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    iconTheme: const IconThemeData(color: AppColors.textPrimary),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(vertical: 16),
    ),
  ),
);
