// ======================================================
// analyzer_event.dart — Analyzer BLoC Events
// Events สำหรับ trigger การวิเคราะห์ผ่าน Gemini API
// ======================================================

part of 'analyzer_bloc.dart';

/// Base class สำหรับ Analyzer events ทั้งหมด
abstract class AnalyzerEvent extends Equatable {
  const AnalyzerEvent();

  @override
  List<Object?> get props => [];
}

/// Event: เริ่มวิเคราะห์ข้อความส่วนผสม
class AnalyzeIngredientsEvent extends AnalyzerEvent {
  /// ข้อความส่วนผสมที่ user ตรวจสอบแล้วใน Form
  final String rawText;

  const AnalyzeIngredientsEvent({required this.rawText});

  @override
  List<Object?> get props => [rawText];
}

/// Event: บันทึกผลการวิเคราะห์ลง Drift Database
class SaveAnalysisResultEvent extends AnalyzerEvent {
  const SaveAnalysisResultEvent();
}

/// Event: รีเซ็ต Analyzer กลับสู่สถานะเริ่มต้น
class ResetAnalyzerEvent extends AnalyzerEvent {
  const ResetAnalyzerEvent();
}
