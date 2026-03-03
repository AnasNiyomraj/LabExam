// ======================================================
// failures.dart — Failure Classes สำหรับ Error Handling
// ใช้ dartz.Either<Failure, T> เพื่อจัดการ error
// แทนการ throw Exception แบบดั้งเดิม
// ======================================================

import 'package:equatable/equatable.dart';

/// Base class สำหรับ Failure ทุกประเภทในแอป
abstract class Failure extends Equatable {
  /// ข้อความแสดงข้อผิดพลาดสำหรับแสดงใน UI
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

/// Failure เมื่อเกิดปัญหาเชื่อมต่อเซิร์ฟเวอร์ (Dio error, HTTP error)
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({
    required super.message,
    this.statusCode,
  });

  @override
  List<Object> get props => [message, statusCode ?? 0];
}

/// Failure เมื่อเกิดปัญหากับ Cache ใน Hive
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// Failure เมื่อเกิดปัญหากับ Local Database (Drift/SQLite)
class DatabaseFailure extends Failure {
  const DatabaseFailure({required super.message});
}

/// Failure เมื่อไม่มีการเชื่อมต่ออินเทอร์เน็ต
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้',
  });
}

/// Failure เมื่อ parse JSON response ไม่สำเร็จ
class ParseFailure extends Failure {
  const ParseFailure({
    super.message = 'ไม่สามารถแปลงข้อมูลจาก AI ได้ กรุณาลองใหม่',
  });
}

/// Failure เมื่อ validate ข้อมูล input ไม่ผ่าน
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message});
}
