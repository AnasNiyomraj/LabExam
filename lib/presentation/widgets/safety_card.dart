// ======================================================
// safety_card.dart — AnimatedContainer Safety Card
// เปลี่ยนสี background อย่างนุ่มนวลตามระดับความปลอดภัย:
//   Safe = เขียว | Mild = เหลือง | Dangerous = แดง
// ======================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';
import '../../domain/entities/ingredient_entity.dart';

/// Card แสดงระดับความปลอดภัยพร้อม AnimatedContainer
/// สีพื้นหลังเปลี่ยนอย่าง smooth ตาม [entity.safetyLevel]
class SafetyCard extends StatelessWidget {
  final IngredientEntity entity;

  const SafetyCard({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final bgColor = _getBackgroundColor(entity.safetyLevel);
    final icon = _getIcon(entity.safetyLevel);
    final label = _getLabel(entity.safetyLevel);
    final subtitle = _getSubtitle(entity.safetyLevel);

    return AnimatedContainer(
      // animation duration 600ms เพื่อให้ transition นุ่มนวล
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // ไอคอนหลัก
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: Colors.white),
          ),

          const SizedBox(height: 16),

          // ป้ายระดับความปลอดภัย
          Text(
            label,
            style: GoogleFonts.sarabun(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.sarabun(
              fontSize: 14,
              color: Colors.white.withOpacity(0.85),
              height: 1.4,
            ),
          ),

          // แสดงจำนวนสารอันตรายที่พบ (ถ้ามี)
          if (entity.harmfulList.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'พบ ${entity.harmfulList.length} สารที่ควรระวัง',
                style: GoogleFonts.sarabun(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _getBackgroundColor(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return AppColors.safeGreen;
      case SafetyLevel.mild:
        return AppColors.warningAmber;
      case SafetyLevel.dangerous:
        return AppColors.dangerRed;
    }
  }

  IconData _getIcon(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return Icons.verified_outlined;
      case SafetyLevel.mild:
        return Icons.warning_amber_rounded;
      case SafetyLevel.dangerous:
        return Icons.dangerous_outlined;
    }
  }

  String _getLabel(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return 'ปลอดภัย';
      case SafetyLevel.mild:
        return 'ควรระวัง';
      case SafetyLevel.dangerous:
        return 'อันตราย';
    }
  }

  String _getSubtitle(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return 'ส่วนผสมปลอดภัยและเป็นมิตรต่อสิ่งแวดล้อม';
      case SafetyLevel.mild:
        return 'พบสารก่อแพ้เล็กน้อย ควรระวังหากแพ้ง่าย';
      case SafetyLevel.dangerous:
        return 'พบสารอันตราย ไมโครพลาสติก หรือสารเคมีรุนแรง';
    }
  }
}
