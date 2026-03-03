// ======================================================
// ingredient_entity.dart — Domain Entity
// แทนข้อมูลผลการวิเคราะห์ส่วนผสมในระดับ Business Logic
// เป็น Pure Dart ไม่ขึ้นกับ Framework ใดๆ
// ======================================================

import 'package:equatable/equatable.dart';

/// ระดับความปลอดภัยของส่วนผสม
enum SafetyLevel {
  /// ปลอดภัย — ไม่พบสารอันตรายหรือสารก่อแพ้
  safe,

  /// ควรระวัง — พบสารก่อแพ้เล็กน้อย
  mild,

  /// อันตราย — พบสารพิษ สารเคมีอันตราย หรือไมโครพลาสติก
  dangerous,
}

/// Entity หลักสำหรับผลการวิเคราะห์ส่วนผสม
/// ใช้ Equatable เพื่อ compare value ใน tests
class IngredientEntity extends Equatable {
  /// ข้อความส่วนผสมต้นฉบับที่ user ป้อนเข้ามา
  final String originalText;

  /// ผลการวิเคราะห์: มีสารอันตรายหรือไม่
  final bool hasHarmful;

  /// รายการสารที่พบว่าอันตรายหรือก่อแพ้
  final List<String> harmfulList;

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  final String ecoImpact;

  /// ระดับความปลอดภัยโดยรวม
  final SafetyLevel safetyLevel;

  /// เวลาที่วิเคราะห์
  final DateTime analyzedAt;

  const IngredientEntity({
    required this.originalText,
    required this.hasHarmful,
    required this.harmfulList,
    required this.ecoImpact,
    required this.safetyLevel,
    required this.analyzedAt,
  });

  /// สร้าง IngredientEntity จาก safety level string ที่ได้จาก Gemini API
  factory IngredientEntity.fromRaw({
    required String originalText,
    required bool hasHarmful,
    required List<String> harmfulList,
    required String ecoImpact,
    required String safetyLevelStr,
  }) {
    return IngredientEntity(
      originalText: originalText,
      hasHarmful: hasHarmful,
      harmfulList: harmfulList,
      ecoImpact: ecoImpact.isEmpty ? 'ไม่มีข้อมูลผลกระทบต่อสิ่งแวดล้อม' : ecoImpact,
      safetyLevel: _parseSafetyLevel(safetyLevelStr),
      analyzedAt: DateTime.now(),
    );
  }

  /// แปลง string เป็น SafetyLevel enum
  static SafetyLevel _parseSafetyLevel(String level) {
    switch (level.toLowerCase()) {
      case 'safe':
      case 'ปลอดภัย':
        return SafetyLevel.safe;
      case 'mild':
      case 'ควรระวัง':
        return SafetyLevel.mild;
      case 'dangerous':
      case 'อันตราย':
        return SafetyLevel.dangerous;
      default:
        // กรณีไม่ทราบ ให้ถือว่า mild เพื่อความปลอดภัย
        return SafetyLevel.mild;
    }
  }

  @override
  List<Object?> get props => [
        originalText,
        hasHarmful,
        harmfulList,
        ecoImpact,
        safetyLevel,
        analyzedAt,
      ];
}
