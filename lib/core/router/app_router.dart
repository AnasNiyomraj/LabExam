// ======================================================
// app_router.dart — Auto Route Configuration
// กำหนด routes ทั้งหมดของแอปผ่าน @AutoRouterConfig
// ใช้ code generation: dart run build_runner build
// ======================================================

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/ingredient_entity.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/scanner/scanner_screen.dart';
import '../../presentation/screens/ingredient_form/ingredient_form_screen.dart';
import '../../presentation/screens/result/result_screen.dart';
import '../../presentation/screens/detail/detail_screen.dart';

// ไฟล์นี้ถูก generate อัตโนมัติ — รัน build_runner เพื่อสร้าง
part 'app_router.gr.dart';

/// Router configuration หลักของแอป
/// ใช้ @AutoRouterConfig เพื่อ generate router code อัตโนมัติ
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        // หน้าหลัก — รายการประวัติการสแกน
        AutoRoute(
          page: HomeRoute.page,
          path: '/',
          initial: true,
        ),

        // หน้าสแกน — เลือกรูปภาพและ OCR
        AutoRoute(
          page: ScannerRoute.page,
          path: '/scanner',
        ),

        // หน้า Form — ตรวจสอบ/แก้ไขข้อความส่วนผสม
        // รับ rawText เป็น path parameter
        AutoRoute(
          page: IngredientFormRoute.page,
          path: '/ingredient-form',
        ),

        // หน้าผลลัพธ์ — แสดงผลการวิเคราะห์จาก Gemini
        AutoRoute(
          page: ResultRoute.page,
          path: '/result',
        ),

        // หน้ารายละเอียด — ดู record จาก Drift database
        AutoRoute(
          page: DetailRoute.page,
          path: '/detail/:id',
        ),
      ];
}
