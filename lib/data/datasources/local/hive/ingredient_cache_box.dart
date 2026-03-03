// ======================================================
// ingredient_cache_box.dart — Hive Cache Manager
// ใช้ MD5 hash ของข้อความส่วนผสมเป็น cache key
// ตรวจ cache ก่อนเรียก Gemini API เพื่อประหยัด quota
// ======================================================

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:hive/hive.dart';

/// จัดการ Hive cache สำหรับผลการวิเคราะห์ส่วนผสม
class IngredientCacheBox {
  /// Hive box สำหรับเก็บ cache (key: MD5 hash, value: JSON string)
  final Box<String> box;

  const IngredientCacheBox({required this.box});

  /// สร้าง MD5 hash จากข้อความส่วนผสม
  /// ใช้เป็น cache key เพื่อให้ข้อความเดียวกันได้ cache เดิม
  String _hashText(String rawText) {
    final bytes = utf8.encode(rawText.trim().toLowerCase());
    return md5.convert(bytes).toString();
  }

  /// ตรวจสอบว่ามี cache ของข้อความนี้หรือไม่
  bool hasCached(String rawText) {
    final key = _hashText(rawText);
    return box.containsKey(key);
  }

  /// ดึงข้อมูล JSON จาก cache (คืน null ถ้าไม่มี)
  String? getCached(String rawText) {
    final key = _hashText(rawText);
    final cached = box.get(key);
    if (cached != null) {
      print('[HiveCache] พบ cache สำหรับ hash: $key');
    }
    return cached;
  }

  /// บันทึก JSON result ลงใน cache
  Future<void> setCached(String rawText, String jsonResult) async {
    final key = _hashText(rawText);
    await box.put(key, jsonResult);
    print('[HiveCache] บันทึก cache สำหรับ hash: $key');
  }

  /// ลบ cache ของข้อความเฉพาะ
  Future<void> removeCached(String rawText) async {
    final key = _hashText(rawText);
    await box.delete(key);
  }

  /// ล้าง cache ทั้งหมด
  Future<void> clearAll() async {
    await box.clear();
    print('[HiveCache] ล้าง cache ทั้งหมดสำเร็จ');
  }

  /// จำนวน entries ใน cache ปัจจุบัน
  int get cacheCount => box.length;
}
