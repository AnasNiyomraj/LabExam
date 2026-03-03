// ======================================================
// app_theme.dart — Theme Configuration
// กำหนด ThemeData สำหรับ Light/Dark mode
// ใช้ฟอนต์ Sarabun จาก Google Fonts ทั่วทั้งแอป
// ======================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// กำหนด Theme หลักของแอปทั้ง Light และ Dark mode
abstract class AppTheme {
  // ── Light Theme ───────────────────────────────────────────────────────────
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.sagePrimary,
        primary: AppColors.sagePrimary,
        secondary: AppColors.softBrown,
        surface: AppColors.cardWhite,
        background: AppColors.creamWhite,
        error: AppColors.dangerRed,
      ),

      // ใช้ Sarabun เป็นฟอนต์หลักทั่วทั้งแอป
      textTheme: GoogleFonts.sarabunTextTheme(
        ThemeData.light().textTheme.copyWith(
              displayLarge: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
              titleLarge: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
              bodyMedium: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
              ),
              bodySmall: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
      ),

      // AppBar — สะอาด ไม่มีเงา
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.creamWhite,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.sarabun(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),

      // Card — มุมโค้ง เงานุ่ม
      cardTheme: CardThemeData(
        color: AppColors.cardWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.dividerColor, width: 1),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // ElevatedButton — Sage Green
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.sagePrimary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.sarabun(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // InputDecoration — เส้นขอบโค้ง สีเขียว
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.softGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.sagePrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.dangerRed, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: GoogleFonts.sarabun(
          color: AppColors.textHint,
          fontSize: 14,
        ),
      ),

      scaffoldBackgroundColor: AppColors.creamWhite,
      dividerColor: AppColors.dividerColor,
    );
  }

  // ── Dark Theme ────────────────────────────────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.sagePrimary,
        brightness: Brightness.dark,
        primary: AppColors.sageLight,
        secondary: AppColors.warmTan,
        surface: AppColors.darkSurface,
        background: AppColors.darkBackground,
        error: AppColors.dangerRed,
      ),

      // ใช้ Sarabun ใน Dark mode เช่นกัน
      textTheme: GoogleFonts.sarabunTextTheme(
        ThemeData.dark().textTheme,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.sarabun(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF3A3F3A), width: 1),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      scaffoldBackgroundColor: AppColors.darkBackground,
    );
  }
}
