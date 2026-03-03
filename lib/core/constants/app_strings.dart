// ======================================================
// app_strings.dart — ข้อความทั้งหมดในแอป
// รวม String constants สำหรับ UI ทุก Screen
// ใช้ภาษาไทยเป็นหลัก รองรับการขยายเป็น l10n ในอนาคต
// ======================================================

/// ข้อความคงที่ทั้งหมดของแอป Eco & Allergy Scanner
abstract class AppStrings {
  // ── ชื่อแอป ───────────────────────────────────────────────────────────────
  static const String appName = 'Eco & Allergy Scanner';
  static const String appSubtitle = 'สแกนส่วนผสม ตรวจสอบความปลอดภัย';

  // ── Home Screen ───────────────────────────────────────────────────────────
  static const String homeTitle = 'ประวัติการสแกน';
  static const String homeEmpty = 'ยังไม่มีประวัติการสแกน\nกดปุ่มด้านล่างเพื่อเริ่มสแกน';
  static const String homeScanButton = 'สแกนผลิตภัณฑ์';

  // ── Scanner Screen ────────────────────────────────────────────────────────
  static const String scannerTitle = 'สแกนฉลากส่วนผสม';
  static const String scannerPickCamera = 'ถ่ายภาพ';
  static const String scannerPickGallery = 'เลือกจากคลัง';
  static const String scannerProcessing = 'กำลังอ่านข้อความ...';
  static const String scannerSuccess = 'อ่านข้อความสำเร็จ';
  static const String scannerError = 'ไม่สามารถอ่านข้อความได้ กรุณาลองใหม่';
  static const String scannerNoText = 'ไม่พบข้อความในภาพ กรุณาลองภาพอื่น';

  // ── Ingredient Form Screen ────────────────────────────────────────────────
  static const String formTitle = 'ตรวจสอบส่วนผสม';
  static const String formLabel = 'รายการส่วนผสม (Ingredients)';
  static const String formHint = 'วางหรือพิมพ์ข้อความส่วนผสมจากฉลากผลิตภัณฑ์...';
  static const String formAnalyzeButton = 'วิเคราะห์ความปลอดภัย';
  static const String formClearButton = 'ล้างข้อความ';
  // ── Validation Messages ──────────────────────────────────────────────────
  static const String validationEmpty = 'กรุณากรอกข้อความส่วนผสม';
  static const String validationTooShort = 'ข้อความต้องมีความยาวอย่างน้อย 15 ตัวอักษร';

  // ── Result Screen ─────────────────────────────────────────────────────────
  static const String resultTitle = 'ผลการวิเคราะห์';
  static const String resultSafe = 'ปลอดภัย';
  static const String resultMild = 'ควรระวัง';
  static const String resultDangerous = 'อันตราย';
  static const String resultHarmfulList = 'สารที่พบ:';
  static const String resultEcoImpact = 'ผลต่อสิ่งแวดล้อม:';
  static const String resultSaveButton = 'บันทึกผลการวิเคราะห์';
  static const String resultSaved = 'บันทึกสำเร็จ';

  // ── Detail Screen ─────────────────────────────────────────────────────────
  static const String detailTitle = 'รายละเอียด';
  static const String detailOriginalText = 'ข้อความต้นฉบับ:';
  static const String detailAnalyzedAt = 'วิเคราะห์เมื่อ:';

  // ── Loading & Error ───────────────────────────────────────────────────────
  static const String loadingAnalyzing = 'กำลังวิเคราะห์ส่วนผสม...';
  static const String errorGeneral = 'เกิดข้อผิดพลาด กรุณาลองใหม่';
  static const String errorNetwork = 'ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้';
  static const String errorServer = 'เซิร์ฟเวอร์มีปัญหา กรุณาลองใหม่ภายหลัง';
  static const String errorCancelled = 'ยกเลิกการดำเนินการ';
  static const String retryButton = 'ลองใหม่';
  static const String cancelButton = 'ยกเลิก';
  static const String backButton = 'กลับ';
}
