// ======================================================
// analyzer_bloc_test.dart — Unit Test สำหรับ AnalyzerBloc
// ทดสอบ state transitions ผ่าน Mocktail:
//   Loading → AnalyzedSuccess (mock repository สำเร็จ)
//   Loading → Error (mock repository ล้มเหลว)
// ======================================================

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:exam_anas/core/error/failures.dart';
import 'package:exam_anas/domain/entities/ingredient_entity.dart';
import 'package:exam_anas/domain/repositories/ingredient_repository.dart';
import 'package:exam_anas/domain/usecases/analyze_ingredient_usecase.dart';
import 'package:exam_anas/presentation/bloc/analyzer/analyzer_bloc.dart';

// ── Mock Classes ─────────────────────────────────────────────────────────────

/// Mock สำหรับ IngredientRepository (ใช้ Mocktail)
class MockIngredientRepository extends Mock implements IngredientRepository {}

/// Mock สำหรับ AnalyzeIngredientUseCase
class MockAnalyzeIngredientUseCase extends Mock
    implements AnalyzeIngredientUseCase {}

// ── Test Data ─────────────────────────────────────────────────────────────────

/// ข้อมูลทดสอบ: entity ผลการวิเคราะห์ปลอดภัย
final tSafeEntity = IngredientEntity(
  originalText: 'Aqua, Glycerin, Sodium Lauryl Sulfate',
  hasHarmful: false,
  harmfulList: const [],
  ecoImpact: 'ส่วนผสมเป็นมิตรต่อสิ่งแวดล้อม',
  safetyLevel: SafetyLevel.safe,
  analyzedAt: DateTime(2026, 1, 1),
);

/// ข้อมูลทดสอบ: entity ผลการวิเคราะห์อันตราย
final tDangerEntity = IngredientEntity(
  originalText: 'Parabens, Mercury, Formaldehyde',
  hasHarmful: true,
  harmfulList: const ['Parabens', 'Mercury', 'Formaldehyde'],
  ecoImpact: 'ส่วนผสมเป็นอันตรายต่อสิ่งแวดล้อมอย่างรุนแรง',
  safetyLevel: SafetyLevel.dangerous,
  analyzedAt: DateTime(2026, 1, 1),
);

void main() {
  late MockAnalyzeIngredientUseCase mockUseCase;
  late AnalyzerBloc analyzerBloc;

  // ลงทะเบียน fallback values สำหรับ Mocktail
  setUpAll(() {
    registerFallbackValue(const AnalyzeParams(rawText: ''));
  });

  setUp(() {
    mockUseCase = MockAnalyzeIngredientUseCase();
    analyzerBloc = AnalyzerBloc(analyzeIngredientUseCase: mockUseCase);
  });

  tearDown(() => analyzerBloc.close());

  // ── Test Group: Initial State ─────────────────────────────────────────────
  group('Initial State', () {
    test('should emit AnalyzerInitial as initial state', () {
      expect(analyzerBloc.state, isA<AnalyzerInitial>());
    });
  });

  // ── Test Group: AnalyzeIngredientsEvent ──────────────────────────────────
  group('AnalyzeIngredientsEvent', () {
    const tRawText = 'Aqua, Glycerin, Sodium Lauryl Sulfate';

    /// ทดสอบ: สำเร็จ — Loading → AnalyzedSuccess
    blocTest<AnalyzerBloc, AnalyzerState>(
      'should emit [Loading, AnalyzedSuccess] when use case returns Right',
      build: () {
        // กำหนดให้ mock usecase คืน Right (สำเร็จ)
        when(() => mockUseCase(any()))
            .thenAnswer((_) async => Right(tSafeEntity));
        return analyzerBloc;
      },
      act: (bloc) => bloc.add(
        const AnalyzeIngredientsEvent(rawText: tRawText),
      ),
      expect: () => [
        const AnalyzerLoading(),
        AnalyzerAnalyzedSuccess(entity: tSafeEntity),
      ],
      verify: (_) {
        // ตรวจสอบว่า usecase ถูกเรียกด้วย params ที่ถูกต้อง
        verify(() => mockUseCase(
              const AnalyzeParams(rawText: tRawText),
            )).called(1);
      },
    );

    /// ทดสอบ: ล้มเหลว — Loading → Error
    blocTest<AnalyzerBloc, AnalyzerState>(
      'should emit [Loading, Error] when use case returns Left (ServerFailure)',
      build: () {
        // กำหนดให้ mock usecase คืน Left (error)
        when(() => mockUseCase(any())).thenAnswer(
          (_) async => const Left(
            ServerFailure(message: 'เกิดข้อผิดพลาดจาก Gemini API'),
          ),
        );
        return analyzerBloc;
      },
      act: (bloc) => bloc.add(
        const AnalyzeIngredientsEvent(rawText: tRawText),
      ),
      expect: () => [
        const AnalyzerLoading(),
        const AnalyzerError(message: 'เกิดข้อผิดพลาดจาก Gemini API'),
      ],
    );

    /// ทดสอบ: text สั้นเกินไป — Validation Failure
    blocTest<AnalyzerBloc, AnalyzerState>(
      'should emit [Loading, Error] when use case returns ValidationFailure',
      build: () {
        when(() => mockUseCase(any())).thenAnswer(
          (_) async => const Left(
            ValidationFailure(
              message: 'ข้อความต้องมีความยาวอย่างน้อย 15 ตัวอักษร',
            ),
          ),
        );
        return analyzerBloc;
      },
      act: (bloc) => bloc.add(
        const AnalyzeIngredientsEvent(rawText: 'short'),
      ),
      expect: () => [
        const AnalyzerLoading(),
        const AnalyzerError(
          message: 'ข้อความต้องมีความยาวอย่างน้อย 15 ตัวอักษร',
        ),
      ],
    );
  });

  // ── Test Group: ResetAnalyzerEvent ────────────────────────────────────────
  group('ResetAnalyzerEvent', () {
    blocTest<AnalyzerBloc, AnalyzerState>(
      'should emit [Initial] when ResetAnalyzerEvent is added',
      build: () => analyzerBloc,
      seed: () => AnalyzerAnalyzedSuccess(entity: tSafeEntity),
      act: (bloc) => bloc.add(const ResetAnalyzerEvent()),
      expect: () => [const AnalyzerInitial()],
    );
  });
}
