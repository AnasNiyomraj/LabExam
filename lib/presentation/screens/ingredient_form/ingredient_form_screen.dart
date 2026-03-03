// ======================================================
// ingredient_form_screen.dart — Form ตรวจสอบส่วนผสม
// User ตรวจสอบ/แก้ไขข้อความก่อนส่งไป Analyze
// ใช้ GlobalKey<FormState> + Validation rules
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../bloc/analyzer/analyzer_bloc.dart';

/// หน้า Form สำหรับตรวจสอบและส่งข้อความส่วนผสมไปวิเคราะห์
@RoutePage()
class IngredientFormScreen extends StatefulWidget {
  /// ข้อความส่วนผสมที่ได้จาก OCR Scanner (อาจเป็น empty string)
  final String rawText;

  const IngredientFormScreen({
    super.key,
    @PathParam('rawText') this.rawText = '',
  });

  @override
  State<IngredientFormScreen> createState() => _IngredientFormScreenState();
}

class _IngredientFormScreenState extends State<IngredientFormScreen> {
  /// GlobalKey สำหรับ validate Form
  final _formKey = GlobalKey<FormState>();

  /// Controller สำหรับ TextFormField
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    // ใส่ข้อความที่ได้จาก OCR ไว้ใน field อัตโนมัติ
    _textController = TextEditingController(text: widget.rawText);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  /// Validate และส่งข้อมูลไป AnalyzerBloc
  void _onSubmit() {
    // ตรวจสอบ form validation ก่อน
    if (!_formKey.currentState!.validate()) return;

    // Dispatch event ไปยัง AnalyzerBloc
    context.read<AnalyzerBloc>().add(
          AnalyzeIngredientsEvent(rawText: _textController.text.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AnalyzerBloc, AnalyzerState>(
      listener: (context, state) {
        if (state is AnalyzerAnalyzedSuccess) {
          // เมื่อวิเคราะห์สำเร็จ navigate ไป Result Screen
          context.router.push(ResultRoute(entity: state.entity));
        } else if (state is AnalyzerError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message, style: GoogleFonts.sarabun()),
              backgroundColor: AppColors.dangerRed,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.creamWhite,
        appBar: AppBar(
          title: Text(AppStrings.formTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.router.maybePop(),
          ),
          actions: [
            // ปุ่มล้างข้อความ
            IconButton(
              icon: const Icon(Icons.clear_all_rounded),
              tooltip: AppStrings.formClearButton,
              onPressed: () => _textController.clear(),
            ),
          ],
        ),
        body: GestureDetector(
          // ปิด keyboard เมื่อ tap นอก field
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // หัวข้อ
                  Text(
                    'ข้อความส่วนผสม',
                    style: GoogleFonts.sarabun(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // ── TextFormField หลัก ──────────────────────────────────
                  TextFormField(
                    key: const Key('ingredient_text_field'),
                    controller: _textController,
                    maxLines: 10,
                    minLines: 6,
                    style: GoogleFonts.sarabun(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                      height: 1.6,
                    ),
                    decoration: InputDecoration(
                      hintText: AppStrings.formHint,
                      alignLabelWithHint: true,
                    ),
                    // ── Validation Rules ──────────────────────────────────
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.validationEmpty;
                      }
                      if (value.trim().length < 15) {
                        return AppStrings.validationTooShort;
                      }
                      return null; // ผ่าน validation
                    },
                  ),

                  const SizedBox(height: 12),

                  // Hint text
                  Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 14,
                        color: AppColors.textHint,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'ข้อความที่ดีควรเป็นรายการส่วนผสมจากฉลาก\nเช่น "Aqua, Sodium Lauryl Sulfate, ..."',
                          style: GoogleFonts.sarabun(
                            fontSize: 12,
                            color: AppColors.textHint,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // ── ปุ่ม Analyze ─────────────────────────────────────────
                  BlocBuilder<AnalyzerBloc, AnalyzerState>(
                    builder: (context, state) {
                      final isLoading = state is AnalyzerLoading;
                      return ElevatedButton.icon(
                        key: const Key('analyze_button'),
                        onPressed: isLoading ? null : _onSubmit,
                        icon: isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.science_outlined),
                        label: Text(
                          isLoading
                              ? AppStrings.loadingAnalyzing
                              : AppStrings.formAnalyzeButton,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
