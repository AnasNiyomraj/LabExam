// ======================================================
// ingredient_repository_impl.dart — Repository Implementation
// Implements IngredientRepository interface จาก Domain Layer
// ลำดับการดึงข้อมูล: Hive Cache → Gemini API → บันทึก Drift
// ======================================================

import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:drift/drift.dart';

import '../../domain/entities/ingredient_entity.dart';
import '../../domain/repositories/ingredient_repository.dart';
import '../../core/error/failures.dart';
import '../datasources/local/drift/app_database.dart';
import '../datasources/local/hive/ingredient_cache_box.dart';
import '../datasources/remote/gemini_remote_datasource.dart';
import '../models/ingredient_response.dart';

/// Implementation ของ IngredientRepository
/// จัดการ flow: Cache → API → Database
class IngredientRepositoryImpl implements IngredientRepository {
  final GeminiRemoteDataSource remoteDataSource;
  final IngredientCacheBox cacheBox;
  final AppDatabase database;

  const IngredientRepositoryImpl({
    required this.remoteDataSource,
    required this.cacheBox,
    required this.database,
  });

  @override
  Future<Either<Failure, IngredientEntity>> analyzeIngredients(
      String rawText) async {
    try {
      // ── Step 1: ตรวจ Hive Cache ──────────────────────────────────────────
      if (cacheBox.hasCached(rawText)) {
        print('[Repository] พบ cache — ข้ามการเรียก Gemini API');
        final cachedJson = cacheBox.getCached(rawText)!;
        final jsonMap = json.decode(cachedJson) as Map<String, dynamic>;
        final response = IngredientResponse.fromJson(jsonMap);
        return Right(response.toEntity(originalText: rawText));
      }

      // ── Step 2: เรียก Gemini API ─────────────────────────────────────────
      print('[Repository] ไม่พบ cache — เรียก Gemini API');
      final response =
          await remoteDataSource.analyzeIngredients(rawText);

      // ── Step 3: บันทึกลง Hive Cache ─────────────────────────────────────
      await cacheBox.setCached(rawText, json.encode(response.toJson()));

      return Right(response.toEntity(originalText: rawText));
    } on ServerFailure catch (e) {
      return Left(e);
    } on ParseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        ServerFailure(message: 'เกิดข้อผิดพลาดไม่ทราบสาเหตุ: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, int>> saveRecord(IngredientEntity entity) async {
    try {
      final id = await database.insertRecord(
        IngredientRecordsCompanion(
          originalText: Value(entity.originalText),
          harmfulIngredients: Value(json.encode(entity.harmfulList)),
          ecoImpact: Value(entity.ecoImpact),
          safetyLevel: Value(entity.safetyLevel.name),
          createdAt: Value(entity.analyzedAt),
        ),
      );
      print('[Repository] บันทึก record id: $id ลง Drift สำเร็จ');
      return Right(id);
    } catch (e) {
      return Left(
        DatabaseFailure(message: 'ไม่สามารถบันทึกข้อมูลได้: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, List<IngredientEntity>>> getAllRecords() async {
    try {
      final records = await database.getAllRecords();
      final entities = records.map(_recordToEntity).toList();
      return Right(entities);
    } catch (e) {
      return Left(
        DatabaseFailure(message: 'ไม่สามารถดึงข้อมูลได้: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, IngredientEntity>> getRecordById(int id) async {
    try {
      final record = await database.getRecordById(id);
      if (record == null) {
        return const Left(
          DatabaseFailure(message: 'ไม่พบข้อมูล'),
        );
      }
      return Right(_recordToEntity(record));
    } catch (e) {
      return Left(
        DatabaseFailure(message: 'ไม่สามารถดึงข้อมูลได้: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> deleteRecord(int id) async {
    try {
      await database.deleteRecord(id);
      return const Right(true);
    } catch (e) {
      return Left(
        DatabaseFailure(message: 'ไม่สามารถลบข้อมูลได้: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> clearCache() async {
    try {
      await cacheBox.clearAll();
      return const Right(true);
    } catch (e) {
      return Left(
        CacheFailure(message: 'ไม่สามารถล้าง cache ได้: $e'),
      );
    }
  }

  /// แปลง Drift IngredientRecord → Domain IngredientEntity
  IngredientEntity _recordToEntity(IngredientRecord record) {
    final rawList = json.decode(record.harmfulIngredients) as List;
    return IngredientEntity(
      originalText: record.originalText,
      hasHarmful: rawList.isNotEmpty,
      harmfulList: rawList.cast<String>(),
      ecoImpact: record.ecoImpact,
      safetyLevel: _parseSafetyLevel(record.safetyLevel),
      analyzedAt: record.createdAt,
    );
  }

  SafetyLevel _parseSafetyLevel(String level) {
    return SafetyLevel.values.firstWhere(
      (e) => e.name == level,
      orElse: () => SafetyLevel.mild,
    );
  }
}
