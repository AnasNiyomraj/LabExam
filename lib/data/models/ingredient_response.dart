// ======================================================
// ingredient_response.dart — Freezed Data Model
// แทนข้อมูล JSON response จาก Gemini API
// ใช้ @freezed เพื่อ generate immutable data class + fromJson
// รัน: dart run build_runner build
// ======================================================

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/ingredient_entity.dart';

// ไฟล์ที่ generate อัตโนมัติ
part 'ingredient_response.freezed.dart';
part 'ingredient_response.g.dart';

/// Freezed data class สำหรับ JSON response ของ Gemini API
///
/// ตัวอย่าง JSON ที่คาดหวังจาก Gemini:
/// ```json
/// {
///   "hasHarmful": true,
///   "harmfulList": ["Sodium Lauryl Sulfate", "Parabens"],
///   "ecoImpact": "ส่วนผสมมีสารเคมีที่อาจส่งผลต่อระบบนิเวศน้ำ",
///   "safetyLevel": "mild"
/// }
/// ```
@freezed
class IngredientResponse with _$IngredientResponse {
  const factory IngredientResponse({
    /// ผลการตรวจ: มีสารอันตรายหรือสารก่อแพ้หรือไม่
    required bool hasHarmful,

    /// รายการสารที่พบว่าเป็นปัญหา
    @Default([]) List<String> harmfulList,

    /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
    @Default('') String ecoImpact,

    /// ระดับความปลอดภัย: 'safe', 'mild', หรือ 'dangerous'
    @Default('mild') String safetyLevel,
  }) = _IngredientResponse;

  /// สร้าง IngredientResponse จาก JSON map
  factory IngredientResponse.fromJson(Map<String, dynamic> json) =>
      _$IngredientResponseFromJson(json);
}

/// Extension สำหรับแปลง IngredientResponse → IngredientEntity (Domain)
extension IngredientResponseX on IngredientResponse {
  IngredientEntity toEntity({required String originalText}) {
    return IngredientEntity.fromRaw(
      originalText: originalText,
      hasHarmful: hasHarmful,
      harmfulList: harmfulList,
      ecoImpact: ecoImpact,
      safetyLevelStr: safetyLevel,
    );
  }
}
