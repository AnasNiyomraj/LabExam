// ======================================================
// analyzer_state.dart — Analyzer BLoC States
// States สำหรับ lifecycle การวิเคราะห์ผ่าน Gemini:
//   Initial → Loading → AnalyzedSuccess / Error
// ======================================================

part of 'analyzer_bloc.dart';

/// Base class สำหรับ Analyzer states ทั้งหมด
abstract class AnalyzerState extends Equatable {
  const AnalyzerState();

  @override
  List<Object?> get props => [];
}

/// State เริ่มต้น — รอ user กด Analyze
class AnalyzerInitial extends AnalyzerState {
  const AnalyzerInitial();
}

/// State กำลังโหลด — กำลังเรียก Gemini API หรือตรวจ cache
class AnalyzerLoading extends AnalyzerState {
  const AnalyzerLoading();
}

/// State วิเคราะห์สำเร็จ — มีผลลัพธ์จาก Gemini
class AnalyzerAnalyzedSuccess extends AnalyzerState {
  /// ข้อมูล entity ที่ได้จากการวิเคราะห์
  final IngredientEntity entity;

  /// id ของ record ที่บันทึกลง Drift (null ถ้ายังไม่บันทึก)
  final int? savedRecordId;

  const AnalyzerAnalyzedSuccess({
    required this.entity,
    this.savedRecordId,
  });

  @override
  List<Object?> get props => [entity, savedRecordId];
}

/// State เกิดข้อผิดพลาด
class AnalyzerError extends AnalyzerState {
  /// ข้อความ error สำหรับแสดงใน UI
  final String message;

  const AnalyzerError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// State กำลังบันทึก record ลง Database
class AnalyzerSaving extends AnalyzerState {
  final IngredientEntity entity;

  const AnalyzerSaving({required this.entity});

  @override
  List<Object?> get props => [entity];
}
