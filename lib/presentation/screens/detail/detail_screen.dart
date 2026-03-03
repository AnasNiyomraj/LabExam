// ======================================================
// detail_screen.dart — หน้ารายละเอียด Record
// แสดง Drift record แบบเต็ม — Hero ต้นทางมาจาก Home Screen
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../domain/entities/ingredient_entity.dart';
import '../../../domain/repositories/ingredient_repository.dart';
import '../../../injection_container.dart';

/// หน้ารายละเอียด Ingredient Record จาก Drift database
/// Hero destination สำหรับ leaf icon ที่มาจาก Home Screen
@RoutePage()
class DetailScreen extends StatefulWidget {
  /// id ของ record ใน Drift database
  final int id;

  const DetailScreen({super.key, @PathParam('id') required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  IngredientEntity? _entity;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadRecord();
  }

  Future<void> _loadRecord() async {
    final repository = sl<IngredientRepository>();
    final result = await repository.getRecordById(widget.id);

    result.fold(
      (failure) => setState(() {
        _errorMessage = failure.message;
        _isLoading = false;
      }),
      (entity) => setState(() {
        _entity = entity;
        _isLoading = false;
      }),
    );
  }

  Color _getSafetyColor(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return AppColors.safeGreen;
      case SafetyLevel.mild:
        return AppColors.warningAmber;
      case SafetyLevel.dangerous:
        return AppColors.dangerRed;
    }
  }

  IconData _getSafetyIcon(SafetyLevel level) {
    switch (level) {
      case SafetyLevel.safe:
        return Icons.eco_outlined;
      case SafetyLevel.mild:
        return Icons.warning_amber_rounded;
      case SafetyLevel.dangerous:
        return Icons.dangerous_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.creamWhite,
        appBar: AppBar(title: Text(AppStrings.detailTitle)),
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.sagePrimary),
        ),
      );
    }

    if (_entity == null) {
      return Scaffold(
        backgroundColor: AppColors.creamWhite,
        appBar: AppBar(title: Text(AppStrings.detailTitle)),
        body: Center(
          child: Text(
            _errorMessage ?? 'ไม่พบข้อมูล',
            style: GoogleFonts.sarabun(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final entity = _entity!;
    final safetyColor = _getSafetyColor(entity.safetyLevel);
    final safetyIcon = _getSafetyIcon(entity.safetyLevel);

    return Scaffold(
      backgroundColor: AppColors.creamWhite,
      body: CustomScrollView(
        slivers: [
          // ── SliverAppBar พร้อม Hero icon ──────────────────────────────
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: safetyColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white),
              onPressed: () => context.router.maybePop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                AppStrings.detailTitle,
                style: GoogleFonts.sarabun(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              background: Center(
                // Hero destination — รับ animation จาก Home Screen
                child: Hero(
                  tag: 'leaf_icon_${widget.id}',
                  child: Icon(
                    safetyIcon,
                    size: 72,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ),
            ),
          ),

          // ── เนื้อหา Detail ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // วันที่วิเคราะห์
                  Row(
                    children: [
                      const Icon(Icons.access_time_rounded,
                          size: 14, color: AppColors.textHint),
                      const SizedBox(width: 6),
                      Text(
                        '${AppStrings.detailAnalyzedAt} '
                        '${DateFormat('d MMMM yyyy, HH:mm').format(entity.analyzedAt)}',
                        style: GoogleFonts.sarabun(
                          fontSize: 12,
                          color: AppColors.textHint,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // สารอันตรายที่พบ
                  if (entity.harmfulList.isNotEmpty) ...[
                    Text(
                      AppStrings.resultHarmfulList,
                      style: GoogleFonts.sarabun(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...entity.harmfulList.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Icon(Icons.circle,
                                size: 6, color: AppColors.dangerRed),
                            const SizedBox(width: 10),
                            Text(item,
                                style: GoogleFonts.sarabun(fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Eco Impact
                  Text(
                    AppStrings.resultEcoImpact,
                    style: GoogleFonts.sarabun(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    entity.ecoImpact,
                    style: GoogleFonts.sarabun(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ข้อความต้นฉบับ
                  Text(
                    AppStrings.detailOriginalText,
                    style: GoogleFonts.sarabun(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
