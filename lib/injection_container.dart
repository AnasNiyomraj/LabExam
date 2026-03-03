// ======================================================
// injection_container.dart — Dependency Injection Setup
// ลงทะเบียน dependencies ทั้งหมดผ่าน GetIt service locator
// เรียกใช้ครั้งเดียวใน main() ก่อน runApp()
// ======================================================

import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/network/dio_client.dart';
import 'data/datasources/local/drift/app_database.dart';
import 'data/datasources/local/hive/ingredient_cache_box.dart';
import 'data/datasources/remote/gemini_remote_datasource.dart';
import 'data/repositories/ingredient_repository_impl.dart';
import 'domain/repositories/ingredient_repository.dart';
import 'domain/usecases/analyze_ingredient_usecase.dart';
import 'presentation/bloc/scanner/scanner_bloc.dart';
import 'presentation/bloc/analyzer/analyzer_bloc.dart';

/// Global service locator instance
final GetIt sl = GetIt.instance;

/// เริ่มต้น dependency injection — ลงทะเบียน dependency ตามลำดับ layer
Future<void> init() async {
  // ── External Dependencies ─────────────────────────────────────────────────
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // เปิด Hive box สำหรับ cache ส่วนผสม
  final ingredientCacheBox = await Hive.openBox<String>('ingredient_cache');
  sl.registerLazySingleton(() => ingredientCacheBox);

  // ── Core ─────────────────────────────────────────────────────────────────
  sl.registerLazySingleton<Dio>(() => DioClient.create());

  // ── Database ─────────────────────────────────────────────────────────────
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // ── Data Sources ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<GeminiRemoteDataSource>(
    () => GeminiRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<IngredientCacheBox>(
    () => IngredientCacheBox(box: sl()),
  );

  // ── Repositories ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<IngredientRepository>(
    () => IngredientRepositoryImpl(
      remoteDataSource: sl(),
      cacheBox: sl(),
      database: sl(),
    ),
  );

  // ── Use Cases ─────────────────────────────────────────────────────────────
  sl.registerLazySingleton(() => AnalyzeIngredientUseCase(repository: sl()));

  // ── BLoCs (factory เพื่อสร้างใหม่ทุกครั้งที่ต้องการ) ────────────────────
  sl.registerFactory(() => ScannerBloc());
  sl.registerFactory(() => AnalyzerBloc(analyzeIngredientUseCase: sl()));
}
