// ======================================================
// e2e_test.dart — Integration Test (End-to-End)
// ทดสอบ flow ทั้งหมด:
//   เปิดแอป → ไป Scanner → กรอกข้อความ
//   → กด Analyze (Mock API) → บันทึก → กลับ Home
//   → ตรวจสอบว่ามี record ใหม่ใน list
// ======================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:get_it/get_it.dart';

import 'package:exam_anas/main.dart' as app;
import 'package:exam_anas/core/constants/app_strings.dart';
import 'package:exam_anas/domain/entities/ingredient_entity.dart';
import 'package:exam_anas/domain/repositories/ingredient_repository.dart';

// ── Mock Repository ───────────────────────────────────────────────────────────

class MockIngredientRepository extends Mock implements IngredientRepository {}

// ── Test Data ─────────────────────────────────────────────────────────────────

final tEntity = IngredientEntity(
  originalText: 'Aqua, Glycerin, Sodium Lauryl Sulfate, Parabens, Fragrance',
  hasHarmful: true,
  harmfulList: const ['Parabens', 'Fragrance'],
  ecoImpact: 'ส่วนผสมบางตัวอาจส่งผลต่อสิ่งแวดล้อมทางน้ำ',
  safetyLevel: SafetyLevel.mild,
  analyzedAt: DateTime(2026, 3, 4, 12, 0),
);

void main() {
  // เปิดใช้ Integration Test binding
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockIngredientRepository mockRepository;

  setUp(() {
    mockRepository = MockIngredientRepository();

    // ตั้งค่า mock responses
    when(() => mockRepository.analyzeIngredients(any()))
        .thenAnswer((_) async => Right(tEntity));

    when(() => mockRepository.saveRecord(any()))
        .thenAnswer((_) async => const Right(1));

    when(() => mockRepository.getAllRecords())
        .thenAnswer((_) async => Right([tEntity]));

    // แทนที่ repository จริงด้วย mock ใน GetIt
    if (GetIt.I.isRegistered<IngredientRepository>()) {
      GetIt.I.unregister<IngredientRepository>();
    }
    GetIt.I.registerLazySingleton<IngredientRepository>(() => mockRepository);
  });

  group('E2E Test: สแกน → วิเคราะห์ → บันทึก → ตรวจสอบ', () {
    testWidgets(
      'ควรทำ flow ทั้งหมดได้สำเร็จ: Home → Scanner → Form → Result → Save → Home',
      (WidgetTester tester) async {
        // ── Step 1: เปิดแอป ────────────────────────────────────────────────
        await app.main();
        await tester.pumpAndSettle();

        // ตรวจสอบว่าอยู่ที่ Home Screen
        expect(find.text(AppStrings.appName), findsOneWidget);

        // ── Step 2: ไปหน้า Scanner ────────────────────────────────────────
        await tester.tap(find.text(AppStrings.homeScanButton));
        await tester.pumpAndSettle();

        // ตรวจสอบว่าอยู่ที่ Scanner Screen
        expect(find.text(AppStrings.scannerTitle), findsOneWidget);

        // ── Step 3: เลือกกรอกเอง (ข้าม OCR) ─────────────────────────────
        await tester.tap(find.text('กรอกส่วนผสมด้วยตนเอง'));
        await tester.pumpAndSettle();

        // ตรวจสอบว่าอยู่ที่ Form Screen
        expect(find.text(AppStrings.formTitle), findsOneWidget);

        // ── Step 4: กรอกข้อความส่วนผสม ───────────────────────────────────
        const testIngredientText =
            'Aqua, Glycerin, Sodium Lauryl Sulfate, Parabens, Fragrance';

        await tester.enterText(
          find.byKey(const Key('ingredient_text_field')),
          testIngredientText,
        );
        await tester.pumpAndSettle();

        // ── Step 5: กด Analyze ────────────────────────────────────────────
        await tester.tap(find.byKey(const Key('analyze_button')));
        await tester.pumpAndSettle(const Duration(seconds: 3));

        // ตรวจสอบว่าอยู่ที่ Result Screen
        expect(find.text(AppStrings.resultTitle), findsOneWidget);

        // ตรวจสอบว่าแสดงระดับความปลอดภัย 'ควรระวัง'
        expect(find.text('ควรระวัง'), findsOneWidget);

        // ── Step 6: บันทึกผลลัพธ์ ────────────────────────────────────────
        await tester.tap(find.text(AppStrings.resultSaveButton));
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // ตรวจสอบว่าบันทึกสำเร็จ (SnackBar)
        expect(find.text(AppStrings.resultSaved), findsWidgets);

        // ── Step 7: กลับ Home ─────────────────────────────────────────────
        await tester.tap(find.byType(BackButton).first);
        await tester.pumpAndSettle();

        // ── Step 8: ตรวจสอบว่ามี record ใหม่ใน Home List ─────────────────
        // getAllRecords mock คืน list ที่มี 1 รายการ
        expect(
          find.textContaining('Aqua, Glycerin'),
          findsOneWidget,
          reason: 'ควรแสดง record ที่เพิ่งบันทึกใน Home Screen',
        );

        // ตรวจสอบว่า mock ถูกเรียกตามที่คาดหวัง
        verify(() => mockRepository.analyzeIngredients(testIngredientText))
            .called(1);
        verify(() => mockRepository.saveRecord(any())).called(1);
      },
    );
  });
}
