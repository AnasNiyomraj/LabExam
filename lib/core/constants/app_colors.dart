// ======================================================
// app_colors.dart — Color Palette ของแอป
// ออกแบบตามธีม Eco-friendly Minimalist
// ใช้สีจากธรรมชาติ: เขียวสาหร่าย, น้ำตาลดิน, ขาวครีม
// ======================================================

import 'package:flutter/material.dart';

/// Palette สีหลักของแอป Eco & Allergy Scanner
abstract class AppColors {
  // ── Primary: Sage Green — สีเขียวสาหร่ายอ่อน (ความปลอดภัย, ธรรมชาติ) ───
  static const Color sagePrimary = Color(0xFF7C9A6E);
  static const Color sageLight = Color(0xFFA8C49A);
  static const Color sageDark = Color(0xFF4A7C59);

  // ── Secondary: Soft Brown — สีน้ำตาลอ่อน (ดิน, ออร์แกนิก) ─────────────
  static const Color softBrown = Color(0xFF8D6748);
  static const Color warmTan = Color(0xFFB8977E);

  // ── Backgrounds ──────────────────────────────────────────────────────────
  static const Color creamWhite = Color(0xFFFAF8F5);
  static const Color softGrey = Color(0xFFF2F0ED);
  static const Color cardWhite = Color(0xFFFFFFFF);

  // ── Text ──────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textHint = Color(0xFF9E9E9E);

  // ── Safety Levels — สีบ่งบอกระดับความปลอดภัยของส่วนผสม ─────────────────
  /// ระดับปลอดภัย — เขียว
  static const Color safeGreen = Color(0xFF4CAF50);
  static const Color safeGreenLight = Color(0xFFE8F5E9);
  /// ระดับควรระวัง (สารก่อแพ้เล็กน้อย) — เหลือง
  static const Color warningAmber = Color(0xFFF5A623);
  static const Color warningAmberLight = Color(0xFFFFF8E1);
  /// ระดับอันตราย (สารพิษ/ไมโครพลาสติก) — แดง
  static const Color dangerRed = Color(0xFFD0021B);
  static const Color dangerRedLight = Color(0xFFFFEBEE);

  // ── Divider & Shadow ─────────────────────────────────────────────────────
  static const Color dividerColor = Color(0xFFE0DDD9);
  static const Color shadowColor = Color(0x1A000000);

  // ── Dark Theme ───────────────────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF1A1F1A);
  static const Color darkSurface = Color(0xFF252B25);
  static const Color darkCard = Color(0xFF2F362F);
}
