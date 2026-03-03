// ======================================================
// app.dart — Root Widget ของแอปพลิเคชัน
// กำหนด MaterialApp, Router, Theme และ BlocProviders ระดับ Global
// ======================================================

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'core/constants/app_theme.dart';
import 'core/router/app_router.dart';
import 'presentation/bloc/scanner/scanner_bloc.dart';
import 'presentation/bloc/analyzer/analyzer_bloc.dart';

/// Root Widget ที่ครอบทุก Provider และ Router ของแอป
class EcoAllergyApp extends StatefulWidget {
  const EcoAllergyApp({super.key});

  @override
  State<EcoAllergyApp> createState() => _EcoAllergyAppState();
}

class _EcoAllergyAppState extends State<EcoAllergyApp> {
  // สร้าง Router instance ที่ใช้ตลอด lifecycle ของแอป
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ลงทะเบียน ScannerBloc สำหรับจัดการขั้นตอนการสแกน OCR
        BlocProvider<ScannerBloc>(
          create: (_) => GetIt.I<ScannerBloc>(),
        ),
        // ลงทะเบียน AnalyzerBloc สำหรับจัดการการวิเคราะห์ผ่าน Gemini
        BlocProvider<AnalyzerBloc>(
          create: (_) => GetIt.I<AnalyzerBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Eco & Allergy Scanner',
        debugShowCheckedModeBanner: false,

        // ใช้ฟอนต์ Sarabun สำหรับภาษาไทย/อังกฤษ ผ่าน Google Fonts
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,

        // ใช้ auto_route สำหรับ navigation
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
