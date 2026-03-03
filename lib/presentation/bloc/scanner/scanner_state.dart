// ======================================================
// scanner_state.dart — Scanner BLoC States
// States สำหรับ lifecycle การสแกน OCR:
//   Initial → Scanning → ScanSuccess / ScanError
// ======================================================

part of 'scanner_bloc.dart';

/// Base class สำหรับ Scanner states ทั้งหมด
abstract class ScannerState extends Equatable {
  const ScannerState();

  @override
  List<Object?> get props => [];
}

/// State เริ่มต้น — รอ user เลือกรูปภาพ
class ScannerInitial extends ScannerState {
  const ScannerInitial();
}

/// State กำลังสแกน — แสดง loading indicator
class ScannerScanning extends ScannerState {
  const ScannerScanning();
}

/// State สแกนสำเร็จ — มีข้อความที่อ่านได้จาก OCR
class ScannerScanSuccess extends ScannerState {
  /// ข้อความที่อ่านได้จากภาพผ่าน ML Kit
  final String extractedText;

  const ScannerScanSuccess({required this.extractedText});

  @override
  List<Object?> get props => [extractedText];
}

/// State เกิดข้อผิดพลาด — แสดง error message
class ScannerScanError extends ScannerState {
  /// ข้อความ error สำหรับแสดงใน UI
  final String message;

  const ScannerScanError({required this.message});

  @override
  List<Object?> get props => [message];
}
