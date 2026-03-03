// ======================================================
// app_database.dart — Drift Database Configuration
// กำหนด SQLite schema ผ่าน Drift ORM
// Table: ingredient_records — เก็บประวัติการสแกน
// รัน: dart run build_runner build เพื่อ generate .g.dart
// ======================================================

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// ไฟล์ที่ generate อัตโนมัติ
part 'app_database.g.dart';

// ── Table Definition ─────────────────────────────────────────────────────────

/// ตาราง ingredient_records — เก็บประวัติการวิเคราะห์ส่วนผสม
@DataClassName('IngredientRecord')
class IngredientRecords extends Table {
  /// Primary key อัตโนมัติ
  IntColumn get id => integer().autoIncrement()();

  /// ข้อความส่วนผสมต้นฉบับที่ user scan มา
  TextColumn get originalText => text()();

  /// รายการสารอันตรายที่พบ (เก็บเป็น JSON string)
  TextColumn get harmfulIngredients => text().withDefault(const Constant('[]'))();

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  TextColumn get ecoImpact => text().withDefault(const Constant(''))();

  /// ระดับความปลอดภัย: 'safe', 'mild', 'dangerous'
  TextColumn get safetyLevel => text().withDefault(const Constant('mild'))();

  /// วันเวลาที่บันทึก
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// ── Database Class ────────────────────────────────────────────────────────────

/// Drift Database instance สำหรับแอป
@DriftDatabase(tables: [IngredientRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // ── DAO Methods ────────────────────────────────────────────────────────────

  /// ดึง records ทั้งหมด เรียงตามวันที่ล่าสุดก่อน
  Future<List<IngredientRecord>> getAllRecords() {
    return (select(ingredientRecords)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();
  }

  /// ดึง record ตาม id
  Future<IngredientRecord?> getRecordById(int id) {
    return (select(ingredientRecords)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// บันทึก record ใหม่และคืนค่า id
  Future<int> insertRecord(IngredientRecordsCompanion record) {
    return into(ingredientRecords).insert(record);
  }

  /// ลบ record ตาม id
  Future<int> deleteRecord(int id) {
    return (delete(ingredientRecords)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  /// ลบ records ทั้งหมด
  Future<int> clearAllRecords() {
    return delete(ingredientRecords).go();
  }
}

/// เปิด SQLite database file ใน application documents directory
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'eco_allergy_scanner.db'));
    return NativeDatabase.createInBackground(file);
  });
}
