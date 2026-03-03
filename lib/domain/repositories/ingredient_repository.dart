// ======================================================
// ingredient_repository.dart — Repository Interface (Domain Layer)
// กำหนด contract สำหรับการดึงและบันทึกข้อมูลส่วนผสม
// Domain Layer ไม่รู้จัก implementation — รู้จักแค่ interface นี้
// ======================================================

import 'package:dartz/dartz.dart';

import '../entities/ingredient_entity.dart';
import '../../core/error/failures.dart';

/// Abstract interface สำหรับ Repository ของส่วนผสม
/// Data Layer จะ implement interface นี้
abstract class IngredientRepository {
  /// วิเคราะห์ส่วนผสมผ่าน Gemini API
  /// ตรวจ Hive cache ก่อน — ถ้ามีคืน cache ทันที
  /// [rawText] — ข้อความส่วนผสมจากฉลากผลิตภัณฑ์
  Future<Either<Failure, IngredientEntity>> analyzeIngredients(
      String rawText);

  /// บันทึกผลการวิเคราะห์ลง Drift database สำหรับ offline viewing
  Future<Either<Failure, int>> saveRecord(IngredientEntity entity);

  /// ดึงประวัติการสแกนทั้งหมดจาก Drift database
  Future<Either<Failure, List<IngredientEntity>>> getAllRecords();

  /// ดึง record เดียวตาม id จาก Drift database
  Future<Either<Failure, IngredientEntity>> getRecordById(int id);

  /// ลบ record ตาม id
  Future<Either<Failure, bool>> deleteRecord(int id);

  /// ล้าง Hive cache ทั้งหมด
  Future<Either<Failure, bool>> clearCache();
}
