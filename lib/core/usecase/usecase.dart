// ======================================================
// usecase.dart — Base UseCase Abstract Class
// กำหนด contract สำหรับ UseCase ทุกตัวในแอป
// ใช้ dartz.Either เพื่อ return ทั้ง success และ failure
// ======================================================

import 'package:dartz/dartz.dart';

import '../error/failures.dart';

/// Base abstract class สำหรับ UseCase ที่มี parameters
///
/// [Type] — ประเภทข้อมูลที่ return เมื่อสำเร็จ
/// [Params] — ประเภท input parameters
abstract class UseCase<Type, Params> {
  /// เรียกใช้ business logic ของ UseCase
  /// คืนค่า Either<Failure, Type> แทนการ throw exception
  Future<Either<Failure, Type>> call(Params params);
}

/// Base abstract class สำหรับ UseCase ที่ไม่มี parameters
abstract class UseCaseNoParams<Type> {
  Future<Either<Failure, Type>> call();
}

/// Class แทน "ไม่มี parameter" — ใช้แทน void สำหรับ UseCase
class NoParams {
  const NoParams();
}
