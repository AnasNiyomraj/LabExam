// ======================================================
// analyze_ingredient_usecase.dart — Analyze Ingredient Use Case
// Business rule: วิเคราะห์ส่วนผสมและคืนค่า Either<Failure, IngredientEntity>
// UseCase เป็น single-responsibility: ตรวจสอบ input แล้วส่งต่อ repository
// ======================================================

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../entities/ingredient_entity.dart';
import '../repositories/ingredient_repository.dart';

/// Use Case สำหรับวิเคราะห์ส่วนผสม
/// รับ [AnalyzeParams] — validate input ก่อน → เรียก repository
class AnalyzeIngredientUseCase
    implements UseCase<IngredientEntity, AnalyzeParams> {
  final IngredientRepository repository;

  const AnalyzeIngredientUseCase({required this.repository});

  @override
  Future<Either<Failure, IngredientEntity>> call(
      AnalyzeParams params) async {
    // ── Validation ──────────────────────────────────────────────────────────
    // ตรวจสอบว่าข้อความไม่ว่าง
    if (params.rawText.trim().isEmpty) {
      return const Left(
        ValidationFailure(message: 'กรุณากรอกข้อความส่วนผสม'),
      );
    }

    // ตรวจสอบว่าข้อความยาวอย่างน้อย 15 ตัวอักษร
    if (params.rawText.trim().length < 15) {
      return const Left(
        ValidationFailure(
          message: 'ข้อความต้องมีความยาวอย่างน้อย 15 ตัวอักษร',
        ),
      );
    }

    // ── Delegate to Repository ───────────────────────────────────────────────
    return repository.analyzeIngredients(params.rawText.trim());
  }
}

/// Parameters สำหรับ AnalyzeIngredientUseCase
class AnalyzeParams extends Equatable {
  /// ข้อความส่วนผสมดิบจากการสแกน OCR หรือ user input
  final String rawText;

  const AnalyzeParams({required this.rawText});

  @override
  List<Object?> get props => [rawText];
}
