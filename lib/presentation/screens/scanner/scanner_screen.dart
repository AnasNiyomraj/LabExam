// ======================================================
// scanner_screen.dart — หน้าสแกนภาพ
// ให้ user เลือก: ถ่ายรูป หรือ เลือกจาก Gallery
// ใช้ ML Kit OCR อ่านข้อความ แล้ว navigate ไป Form
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../bloc/scanner/scanner_bloc.dart';

/// หน้าเลือกภาพและสแกน OCR สำหรับอ่านส่วนผสม
@RoutePage()
class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScannerBloc, ScannerState>(
      listener: (context, state) {
        if (state is ScannerScanSuccess) {
          // เมื่อสแกนสำเร็จ navigate ไป Form พร้อมส่ง text ที่อ่านได้
          context.router.push(
            IngredientFormRoute(rawText: state.extractedText),
          );
        } else if (state is ScannerScanError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: GoogleFonts.sarabun(),
              ),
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
          title: Text(AppStrings.scannerTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.router.maybePop(),
          ),
        ),
        body: BlocBuilder<ScannerBloc, ScannerState>(
          builder: (context, state) {
            if (state is ScannerScanning) {
              return _buildScanning();
            }
            return _buildPickerOptions(context);
          },
        ),
      ),
    );
  }

  /// แสดง loading ขณะสแกน
  Widget _buildScanning() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppColors.sagePrimary),
          const SizedBox(height: 24),
          Text(
            AppStrings.scannerProcessing,
            style: GoogleFonts.sarabun(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  /// แสดงปุ่มเลือกแหล่งรูปภาพ
  Widget _buildPickerOptions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 32),

          // ไอคอนหลัก
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.safeGreenLight,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.document_scanner_outlined,
                size: 52,
                color: AppColors.sagePrimary,
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'เลือกวิธีสแกนส่วนผสม',
            textAlign: TextAlign.center,
            style: GoogleFonts.sarabun(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'สแกนฉลากส่วนผสมจากผลิตภัณฑ์เครื่องสำอาง\nหรืออาหารที่ต้องการตรวจสอบ',
            textAlign: TextAlign.center,
            style: GoogleFonts.sarabun(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 48),

          // ปุ่มถ่ายรูป
          _OptionCard(
            icon: Icons.camera_alt_outlined,
            title: AppStrings.scannerPickCamera,
            subtitle: 'ถ่ายภาพฉลากส่วนผสมโดยตรง',
            onTap: () => context
                .read<ScannerBloc>()
                .add(const ScanFromCameraEvent()),
          ),

          const SizedBox(height: 16),

          // ปุ่มเลือกจาก Gallery
          _OptionCard(
            icon: Icons.photo_library_outlined,
            title: AppStrings.scannerPickGallery,
            subtitle: 'เลือกรูปภาพที่มีอยู่แล้ว',
            onTap: () => context
                .read<ScannerBloc>()
                .add(const ScanFromGalleryEvent()),
          ),

          const SizedBox(height: 24),

          // ปุ่มกรอกเองโดยไม่ต้องสแกน
          TextButton.icon(
            onPressed: () => context.router.push(
              IngredientFormRoute(rawText: ''),
            ),
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: Text(
              'กรอกส่วนผสมด้วยตนเอง',
              style: GoogleFonts.sarabun(fontSize: 14),
            ),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Card widget สำหรับตัวเลือกการสแกน
class _OptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OptionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.dividerColor),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.safeGreenLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.sagePrimary, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.sarabun(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.sarabun(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textHint,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
