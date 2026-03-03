// ======================================================
// ingredient_record_card.dart — Card Widget สำหรับประวัติ
// แสดงข้อมูลสรุปของแต่ละ ingredient record ใน Home Screen
// มี Hero widget สำหรับ leaf icon animation
// ======================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../domain/entities/ingredient_entity.dart';

/// Card แสดงประวัติการสแกนส่วนผสมแต่ละรายการ
class IngredientRecordCard extends StatelessWidget {
  final IngredientEntity entity;
  final String heroTag;
  final VoidCallback onTap;

  const IngredientRecordCard({
    super.key,
    required this.entity,
    required this.heroTag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final safetyColor = _getSafetyColor(entity.safetyLevel);
    final safetyLabel = _getSafetyLabel(entity.safetyLevel);
    final safetyIcon = _getSafetyIcon(entity.safetyLevel);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.dividerColor),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Hero icon สำหรับ animation ไป Detail Screen
              Hero(
                tag: heroTag,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: safetyColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(safetyIcon, color: safetyColor, size: 26),
                ),
              ),
              const SizedBox(width: 12),

              // เนื้อหา
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entity.originalText.length > 60
                          ? '${entity.originalText.substring(0, 60)}...'
                          : entity.originalText,
                      style: GoogleFonts.sarabun(
                        fontSize: 13,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        // แสดงวันที่
                        Icon(
                          Icons.access_time_rounded,
                          size: 12,
                          color: AppColors.textHint,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('d MMM yyyy, HH:mm').format(entity.analyzedAt),
                          style: GoogleFonts.sarabun(
                            fontSize: 11,
                            color: AppColors.textHint,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Safety level badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: safetyColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  safetyLabel,
                  style: GoogleFonts.sarabun(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: safetyColor,
                  ),
                ),
              ),

              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textHint, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Color _getSafetyColor(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return AppColors.safeGreen;
      case SafetyLevel.mild:
        return AppColors.warningAmber;
      case SafetyLevel.dangerous:
        return AppColors.dangerRed;
    }
  }

  String _getSafetyLabel(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return 'ปลอดภัย';
      case SafetyLevel.mild:
        return 'ควรระวัง';
      case SafetyLevel.dangerous:
        return 'อันตราย';
    }
  }

  IconData _getSafetyIcon(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return Icons.eco_outlined;
      case SafetyLevel.mild:
        return Icons.warning_amber_rounded;
      case SafetyLevel.dangerous:
        return Icons.dangerous_outlined;
    }
  }
}
