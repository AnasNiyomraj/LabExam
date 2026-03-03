// ======================================================
// scanner_event.dart — Scanner BLoC Events
// Events ที่ trigger การสแกน OCR จากกล้องหรือ Gallery
// ======================================================

part of 'scanner_bloc.dart';

/// Base class สำหรับ Scanner events ทั้งหมด
abstract class ScannerEvent extends Equatable {
  const ScannerEvent();

  @override
  List<Object?> get props => [];
}

/// Event: เริ่มสแกนจากกล้องถ่ายรูป
class ScanFromCameraEvent extends ScannerEvent {
  const ScanFromCameraEvent();
}

/// Event: เริ่มสแกนจากรูปภาพใน Gallery
class ScanFromGalleryEvent extends ScannerEvent {
  const ScanFromGalleryEvent();
}

/// Event: รีเซ็ต Scanner กลับสู่สถานะเริ่มต้น
class ResetScannerEvent extends ScannerEvent {
  const ResetScannerEvent();
}
