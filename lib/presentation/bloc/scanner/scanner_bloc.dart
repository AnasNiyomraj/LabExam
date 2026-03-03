// ======================================================
// scanner_bloc.dart — Scanner BLoC
// จัดการ state สำหรับการสแกนภาพด้วย ML Kit OCR
// ใช้ image_picker เพื่อเลือกภาพจากกล้องหรือ Gallery
// ======================================================

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

part 'scanner_event.dart';
part 'scanner_state.dart';

/// BLoC สำหรับจัดการขั้นตอนการสแกนภาพด้วย OCR
class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final ImagePicker _imagePicker = ImagePicker();
  final TextRecognizer _textRecognizer = TextRecognizer();

  ScannerBloc() : super(const ScannerInitial()) {
    on<ScanFromCameraEvent>(_onScanFromCamera);
    on<ScanFromGalleryEvent>(_onScanFromGallery);
    on<ResetScannerEvent>(_onResetScanner);
  }

  /// จัดการการสแกนจากกล้องถ่ายรูป
  Future<void> _onScanFromCamera(
    ScanFromCameraEvent event,
    Emitter<ScannerState> emit,
  ) async {
    await _pickAndProcess(ImageSource.camera, emit);
  }

  /// จัดการการสแกนจาก Gallery
  Future<void> _onScanFromGallery(
    ScanFromGalleryEvent event,
    Emitter<ScannerState> emit,
  ) async {
    await _pickAndProcess(ImageSource.gallery, emit);
  }

  /// รีเซ็ตกลับสู่ state เริ่มต้น
  void _onResetScanner(
    ResetScannerEvent event,
    Emitter<ScannerState> emit,
  ) {
    emit(const ScannerInitial());
  }

  /// เลือกรูปภาพและประมวลผล OCR ด้วย ML Kit
  Future<void> _pickAndProcess(
    ImageSource source,
    Emitter<ScannerState> emit,
  ) async {
    emit(const ScannerScanning());

    try {
      // เลือกรูปภาพจาก source ที่กำหนด
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85, // ลด quality เพื่อ OCR ทำงานเร็วขึ้น
      );

      if (pickedFile == null) {
        // user ยกเลิกการเลือกรูป
        emit(const ScannerInitial());
        return;
      }

      // สร้าง InputImage สำหรับ ML Kit
      final inputImage = InputImage.fromFilePath(pickedFile.path);

      // รัน OCR เพื่ออ่านข้อความจากภาพ
      final RecognizedText recognizedText =
          await _textRecognizer.processImage(inputImage);

      final extractedText = recognizedText.text.trim();

      if (extractedText.isEmpty) {
        emit(const ScannerScanError(
            message: 'ไม่พบข้อความในภาพ กรุณาลองภาพอื่น'));
        return;
      }

      print('[ScannerBloc] อ่านข้อความสำเร็จ: ${extractedText.length} ตัวอักษร');
      emit(ScannerScanSuccess(extractedText: extractedText));
    } catch (e) {
      emit(ScannerScanError(
          message: 'ไม่สามารถอ่านข้อความได้: $e'));
    }
  }

  @override
  Future<void> close() {
    // ปิด TextRecognizer เพื่อคืน resource เมื่อ BLoC ถูก dispose
    _textRecognizer.close();
    return super.close();
  }
}
