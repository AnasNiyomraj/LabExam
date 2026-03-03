// ======================================================
// analyzer_bloc.dart — Analyzer BLoC
// จัดการ state สำหรับการวิเคราะห์ส่วนผสมผ่าน Gemini API
// ทำงานผ่าน AnalyzeIngredientUseCase (Clean Architecture)
// ======================================================

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/ingredient_entity.dart';
import '../../../domain/usecases/analyze_ingredient_usecase.dart';
import '../../../domain/repositories/ingredient_repository.dart';
import '../../../injection_container.dart';

part 'analyzer_event.dart';
part 'analyzer_state.dart';

/// BLoC สำหรับจัดการการวิเคราะห์ส่วนผสม
class AnalyzerBloc extends Bloc<AnalyzerEvent, AnalyzerState> {
  final AnalyzeIngredientUseCase analyzeIngredientUseCase;

  AnalyzerBloc({required this.analyzeIngredientUseCase})
      : super(const AnalyzerInitial()) {
    on<AnalyzeIngredientsEvent>(_onAnalyzeIngredients);
    on<SaveAnalysisResultEvent>(_onSaveAnalysisResult);
    on<ResetAnalyzerEvent>(_onResetAnalyzer);
  }

  /// จัดการการวิเคราะห์ส่วนผสม
  Future<void> _onAnalyzeIngredients(
    AnalyzeIngredientsEvent event,
    Emitter<AnalyzerState> emit,
  ) async {
    // เปลี่ยน state เป็น Loading ก่อน
    emit(const AnalyzerLoading());

    // เรียก UseCase ซึ่งจะ: validate → cache → API
    final result = await analyzeIngredientUseCase(
      AnalyzeParams(rawText: event.rawText),
    );

    // จัดการผลลัพธ์ด้วย dartz fold
    result.fold(
      // กรณีเกิด Failure — emit error state
      (failure) => emit(AnalyzerError(message: failure.message)),
      // กรณีสำเร็จ — emit success state พร้อม entity
      (entity) => emit(AnalyzerAnalyzedSuccess(entity: entity)),
    );
  }

  /// บันทึกผลการวิเคราะห์ปัจจุบันลง Drift Database
  Future<void> _onSaveAnalysisResult(
    SaveAnalysisResultEvent event,
    Emitter<AnalyzerState> emit,
  ) async {
    final currentState = state;
    if (currentState is! AnalyzerAnalyzedSuccess) return;

    emit(AnalyzerSaving(entity: currentState.entity));

    final repository = sl<IngredientRepository>();
    final result = await repository.saveRecord(currentState.entity);

    result.fold(
      (failure) => emit(AnalyzerError(message: failure.message)),
      (savedId) => emit(
        AnalyzerAnalyzedSuccess(
          entity: currentState.entity,
          savedRecordId: savedId,
        ),
      ),
    );
  }

  /// รีเซ็ต Analyzer กลับสู่สถานะเริ่มต้น
  void _onResetAnalyzer(
    ResetAnalyzerEvent event,
    Emitter<AnalyzerState> emit,
  ) {
    emit(const AnalyzerInitial());
  }
}
