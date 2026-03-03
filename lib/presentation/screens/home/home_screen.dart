// ======================================================
// home_screen.dart — หน้าหลัก (History List)
// แสดงรายการประวัติการสแกน จาก Drift Database
// ใช้ Hero widget สำหรับ animation ไปยัง Detail Screen
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/entities/ingredient_entity.dart';
import '../../../domain/repositories/ingredient_repository.dart';
import '../../../injection_container.dart';
import 'widgets/ingredient_record_card.dart';

/// หน้าหลักแสดงประวัติการสแกนส่วนผสม
@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<IngredientEntity> _records = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  /// โหลดรายการประวัติจาก Drift database
  Future<void> _loadRecords() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final repository = sl<IngredientRepository>();
    final result = await repository.getAllRecords();

    result.fold(
      (failure) => setState(() {
        _errorMessage = failure.message;
        _isLoading = false;
      }),
      (records) => setState(() {
        _records = records;
        _isLoading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamWhite,
      appBar: AppBar(
        title: Text(
          AppStrings.appName,
          style: GoogleFonts.sarabun(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: AppColors.sagePrimary),
            tooltip: 'รีเฟรชข้อมูล',
            onPressed: _loadRecords,
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.push(const ScannerRoute()),
        backgroundColor: AppColors.sagePrimary,
        icon: const Icon(Icons.document_scanner_outlined, color: Colors.white),
        label: Text(
          AppStrings.homeScanButton,
          style: GoogleFonts.sarabun(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.sagePrimary),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.dangerRed),
            const SizedBox(height: 16),
            Text(_errorMessage!, style: GoogleFonts.sarabun(color: AppColors.textSecondary)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _loadRecords,
              icon: const Icon(Icons.refresh),
              label: const Text(AppStrings.retryButton),
            ),
          ],
        ),
      );
    }

    if (_records.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hero tag สำหรับ leaf icon ที่จะ animate ไป Detail Screen
            Hero(
              tag: 'leaf_icon_home',
              child: Icon(
                Icons.eco_outlined,
                size: 72,
                color: AppColors.sageLight,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppStrings.homeEmpty,
              textAlign: TextAlign.center,
              style: GoogleFonts.sarabun(
                color: AppColors.textSecondary,
                fontSize: 16,
                height: 1.6,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.sagePrimary,
      onRefresh: _loadRecords,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 100),
        itemCount: _records.length,
        itemBuilder: (context, index) {
          final record = _records[index];
          return IngredientRecordCard(
            entity: record,
            heroTag: 'leaf_icon_$index',
            onTap: () => context.router.push(
              DetailRoute(id: index),
            ),
          );
        },
      ),
    );
  }
}
