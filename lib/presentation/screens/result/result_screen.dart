// ======================================================
// result_screen.dart — หน้าแสดงผลการวิเคราะห์
// ใช้ AnimatedContainer เพลี่ยนสี background ตามระดับความปลอดภัย
// ให้ user บันทึกผลลัพธ์ลง Drift Database
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../domain/entities/ingredient_entity.dart';
import '../../bloc/analyzer/analyzer_bloc.dart';
import '../../widgets/safety_card.dart';

/// หน้าแสดงผลการวิเคราะห์ส่วนผสมจาก Gemini AI
@RoutePage()
class ResultScreen extends StatelessWidget {
  /// Entity ที่ได้จาก AnalyzerBloc
  final IngredientEntity entity;

  const ResultScreen({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AnalyzerBloc, AnalyzerState>(
      listener: (context, state) {
        if (state is AnalyzerAnalyzedSuccess && state.savedRecordId != null) {
          // แสดง SnackBar ยืนยันการบันทึก
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(AppStrings.resultSaved, style: GoogleFonts.sarabun()),
                ],
              ),
              backgroundColor: AppColors.safeGreen,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        } else if (state is AnalyzerError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message, style: GoogleFonts.sarabun()),
              backgroundColor: AppColors.dangerRed,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.creamWhite,
        appBar: AppBar(
          title: Text(AppStrings.resultTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.router.popUntilRoot(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── SafetyCard พร้อม AnimatedContainer ─────────────────────
              SafetyCard(entity: entity),

              const SizedBox(height: 24),

              // ── รายการสารอันตรายที่พบ ───────────────────────────────────
              if (entity.harmfulList.isNotEmpty) ...[
                _SectionHeader(
                  icon: Icons.warning_amber_rounded,
                  title: AppStrings.resultHarmfulList,
                  iconColor: AppColors.warningAmber,
                ),
                const SizedBox(height: 12),
                ...entity.harmfulList.map(
                  (item) => _HarmfulItem(name: item),
                ),
                const SizedBox(height: 24),
              ],

              // ── ผลกระทบต่อสิ่งแวดล้อม ───────────────────────────────────
              _SectionHeader(
                icon: Icons.eco_outlined,
                title: AppStrings.resultEcoImpact,
                iconColor: AppColors.sagePrimary,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.safeGreenLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.sageLight.withOpacity(0.4)),
                ),
                child: Text(
                  entity.ecoImpact,
                  style: GoogleFonts.sarabun(
                    fontSize: 14,
                    color: AppColors.sageDark,
                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ── ข้อความต้นฉบับ ─────────────────────────────────────────
              _SectionHeader(
                icon: Icons.description_outlined,
                title: 'ข้อความส่วนผสมต้นฉบับ:',
                iconColor: AppColors.textSecondary,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.softGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  entity.originalText,
                  style: GoogleFonts.sarabun(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ── ปุ่มบันทึก ─────────────────────────────────────────────
              BlocBuilder<AnalyzerBloc, AnalyzerState>(
                builder: (context, state) {
                  final isSaving = state is AnalyzerSaving;
                  final isSaved = state is AnalyzerAnalyzedSuccess &&
                      state.savedRecordId != null;

                  return ElevatedButton.icon(
                    onPressed: isSaving || isSaved
                        ? null
                        : () => context
                            .read<AnalyzerBloc>()
                            .add(const SaveAnalysisResultEvent()),
                    icon: isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Icon(
                            isSaved
                                ? Icons.check_circle_outline
                                : Icons.save_outlined,
                          ),
                    label: Text(
                      isSaved
                          ? AppStrings.resultSaved
                          : AppStrings.resultSaveButton,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Header ของแต่ละ Section
class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color iconColor;

  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.sarabun(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// แสดงชื่อสารอันตรายแต่ละรายการ
class _HarmfulItem extends StatelessWidget {
  final String name;

  const _HarmfulItem({required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 6, color: AppColors.dangerRed),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: GoogleFonts.sarabun(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
