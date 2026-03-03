// ======================================================
// ingredient_form_screen_test.dart — Widget Test
// ทดสอบ Form validation:
//   1. Submit ด้วย empty text → แสดง error "กรุณากรอกข้อความ"
//   2. Submit ด้วยข้อความสั้น → แสดง error "อย่างน้อย 15 ตัวอักษร"
//   3. Submit ด้วยข้อความถูกต้อง → ไม่แสดง error
// ======================================================

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';

import 'package:exam_anas/core/constants/app_strings.dart';
import 'package:exam_anas/presentation/bloc/analyzer/analyzer_bloc.dart';
import 'package:exam_anas/presentation/screens/ingredient_form/ingredient_form_screen.dart';

// ── Mock Classes ─────────────────────────────────────────────────────────────

class MockAnalyzerBloc extends MockBloc<AnalyzerEvent, AnalyzerState>
    implements AnalyzerBloc {}

// ── Helper: สร้าง Widget สำหรับทดสอบ ────────────────────────────────────────

Widget buildTestWidget({
  required MockAnalyzerBloc mockBloc,
  String rawText = '',
}) {
  return MaterialApp(
    // ปิด Google Fonts network requests ใน test environment
    theme: ThemeData(
      textTheme: GoogleFonts.sarabunTextTheme(),
    ),
    home: BlocProvider<AnalyzerBloc>.value(
      value: mockBloc,
      child: IngredientFormScreen(rawText: rawText),
    ),
  );
}

void main() {
  late MockAnalyzerBloc mockAnalyzerBloc;

  setUp(() {
    mockAnalyzerBloc = MockAnalyzerBloc();
    // กำหนด initial state
    when(() => mockAnalyzerBloc.state).thenReturn(const AnalyzerInitial());
  });

  tearDown(() => mockAnalyzerBloc.close());

  // ── Test Group: Empty Text Validation ────────────────────────────────────
  group('Form Validation - Empty Text', () {
    testWidgets(
      'should show validation error when submitting with empty text',
      (WidgetTester tester) async {
        // จัด Widget
        await tester.pumpWidget(
          buildTestWidget(mockBloc: mockAnalyzerBloc),
        );

        // ค้นหาปุ่ม Analyze และกด
        final analyzeButton = find.byKey(const Key('analyze_button'));
        expect(analyzeButton, findsOneWidget);

        await tester.tap(analyzeButton);
        await tester.pump(); // trigger rebuild

        // ตรวจสอบว่า error message แสดงขึ้น
        expect(
          find.text(AppStrings.validationEmpty),
          findsOneWidget,
          reason: 'ควรแสดง error เมื่อ field ว่าง',
        );
      },
    );
  });

  // ── Test Group: Too Short Text Validation ────────────────────────────────
  group('Form Validation - Text Too Short', () {
    testWidgets(
      'should show validation error when text is shorter than 15 characters',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          buildTestWidget(mockBloc: mockAnalyzerBloc),
        );

        // ใส่ข้อความสั้นกว่า 15 ตัวอักษร
        final textField = find.byKey(const Key('ingredient_text_field'));
        await tester.enterText(textField, 'Aqua, Glyc');

        // กดปุ่ม Analyze
        await tester.tap(find.byKey(const Key('analyze_button')));
        await tester.pump();

        // ตรวจสอบ error message
        expect(
          find.text(AppStrings.validationTooShort),
          findsOneWidget,
          reason: 'ควรแสดง error เมื่อข้อความสั้นกว่า 15 ตัวอักษร',
        );
      },
    );
  });

  // ── Test Group: Valid Text ────────────────────────────────────────────────
  group('Form Validation - Valid Text', () {
    testWidgets(
      'should not show validation error when text is valid (>=15 chars)',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          buildTestWidget(mockBloc: mockAnalyzerBloc),
        );

        // ใส่ข้อความถูกต้อง (ยาวกว่า 15 ตัวอักษร)
        final textField = find.byKey(const Key('ingredient_text_field'));
        await tester.enterText(
          textField,
          'Aqua, Glycerin, Sodium Lauryl Sulfate',
        );

        await tester.tap(find.byKey(const Key('analyze_button')));
        await tester.pump();

        // ตรวจสอบว่าไม่มี validation error
        expect(find.text(AppStrings.validationEmpty), findsNothing);
        expect(find.text(AppStrings.validationTooShort), findsNothing);
      },
    );
  });

  // ── Test Group: Pre-filled Text ───────────────────────────────────────────
  group('Pre-filled Text from OCR', () {
    testWidgets(
      'should pre-fill text field with rawText from scanner',
      (WidgetTester tester) async {
        const preFilledText = 'Aqua, Glycerin, Sodium Lauryl Sulfate, Parabens';

        await tester.pumpWidget(
          buildTestWidget(
            mockBloc: mockAnalyzerBloc,
            rawText: preFilledText,
          ),
        );

        // ตรวจสอบว่า text ถูกใส่ไว้ใน field แล้ว
        final textField = find.byKey(const Key('ingredient_text_field'));
        expect(
          (tester.widget(textField) as TextFormField).controller?.text,
          equals(preFilledText),
        );
      },
    );
  });
}
