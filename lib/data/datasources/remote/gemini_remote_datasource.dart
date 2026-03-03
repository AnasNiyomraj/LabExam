// ======================================================
// gemini_remote_datasource.dart — Gemini API Data Source
// เรียก Gemini REST API ผ่าน Dio เพื่อวิเคราะห์ส่วนผสม
// Prompt: ให้ Gemini ตอบกลับเป็น JSON สำหรับ parse ด้วย Freezed
// ======================================================

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../models/ingredient_response.dart';
import '../../../core/error/failures.dart';

/// Abstract interface สำหรับ Remote Data Source
abstract class GeminiRemoteDataSource {
  /// เรียก Gemini API เพื่อวิเคราะห์ข้อความส่วนผสม
  /// Throws [ServerFailure] ถ้า HTTP error หรือ parse ไม่สำเร็จ
  Future<IngredientResponse> analyzeIngredients(String rawText);
}

/// Implementation จริงที่เรียก Gemini REST API
class GeminiRemoteDataSourceImpl implements GeminiRemoteDataSource {
  final Dio dio;

  GeminiRemoteDataSourceImpl({required this.dio});

  @override
  Future<IngredientResponse> analyzeIngredients(String rawText) async {
    final model = dotenv.env['GEMINI_MODEL'] ?? 'gemini-1.5-flash';
    final endpoint = '/models/$model:generateContent';

    // ── สร้าง Prompt สำหรับ Gemini ─────────────────────────────────────────
    // บอกให้ตอบกลับเป็น JSON เท่านั้น เพื่อ parse ง่าย
    final prompt = '''
จงวิเคราะห์ข้อความส่วนผสม (Ingredients) นี้ ว่ามีสารที่ก่อให้เกิดอาการแพ้ 
สารอันตราย หรือไมโครพลาสติกที่ทำลายสิ่งแวดล้อมหรือไม่ 
และตอบกลับมาเป็น JSON เท่านั้น (ห้ามมีข้อความอื่นนอกเหนือจาก JSON):
{
  "hasHarmful": boolean,
  "harmfulList": ["ชื่อสาร 1", "ชื่อสาร 2"],
  "ecoImpact": "คำอธิบายผลกระทบสิ่งแวดล้อมเป็นภาษาไทย",
  "safetyLevel": "safe" หรือ "mild" หรือ "dangerous"
}

สำคัญ: ตอบกลับเป็น JSON object เท่านั้น ห้ามมี markdown, code block, หรือคำอธิบายเพิ่มเติม

ข้อความส่วนผสม:
$rawText
''';

    try {
      final response = await dio.post<Map<String, dynamic>>(
        endpoint,
        data: {
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.1, // ลด creativity เพื่อให้ตอบ JSON ตรงๆ
            'maxOutputTokens': 1024,
            'responseMimeType': 'application/json',
          },
        },
      );

      // ── Parse Gemini Response ───────────────────────────────────────────
      final data = response.data;
      if (data == null) {
        throw const ParseFailure(message: 'Gemini API ไม่ได้ส่งข้อมูลกลับมา');
      }

      final candidates = data['candidates'] as List?;
      if (candidates == null || candidates.isEmpty) {
        // ตรวจสอบว่ามี error message จาก API หรือไม่
        final error = data['error'];
        if (error != null) {
          throw ServerFailure(message: 'Gemini API error: ${error['message'] ?? error}');
        }
        throw const ParseFailure(message: 'ไม่พบผลลัพธ์จาก Gemini API');
      }

      final content = candidates[0]['content'];
      if (content == null) {
        // อาจมี finishReason เป็น SAFETY หรือ RECITATION
        final finishReason = candidates[0]['finishReason'] ?? 'UNKNOWN';
        throw ParseFailure(message: 'Gemini หยุดตอบกลับ (เหตุผล: $finishReason)');
      }

      final parts = content['parts'] as List?;
      if (parts == null || parts.isEmpty) {
        throw const ParseFailure(message: 'ไม่พบเนื้อหาจาก Gemini API');
      }

      final text = parts[0]['text'] as String;
      print('[GeminiDS] Raw response text: $text');

      // ดึง JSON จาก response text (ลบ markdown code block ถ้ามี)
      final cleanedJson = _extractJson(text);
      print('[GeminiDS] Cleaned JSON: $cleanedJson');

      final jsonMap = json.decode(cleanedJson) as Map<String, dynamic>;

      return IngredientResponse.fromJson(jsonMap);
    } on ServerFailure {
      rethrow;
    } on ParseFailure {
      rethrow;
    } on DioException catch (e) {
      // แปลง DioException เป็น ServerFailure สำหรับ domain layer
      throw ServerFailure(
        message: 'เกิดข้อผิดพลาดจาก Gemini API: ${e.message}',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('[GeminiDS] Unexpected error: $e');
      throw ParseFailure(message: 'ไม่สามารถแปลงข้อมูลจาก AI ได้: $e');
    }
  }

  /// ดึง JSON string จาก response ที่อาจถูกห่อด้วย markdown code block
  String _extractJson(String text) {
    // ลบ ```json ... ``` ถ้ามี
    final jsonRegex = RegExp(r'```(?:json)?\s*([\s\S]*?)\s*```');
    final match = jsonRegex.firstMatch(text);
    if (match != null) {
      return match.group(1)!.trim();
    }

    // พยายามหา JSON object จาก text ที่มีข้อความอื่นปน
    final jsonObjRegex = RegExp(r'\{[\s\S]*\}');
    final objMatch = jsonObjRegex.firstMatch(text);
    if (objMatch != null) {
      return objMatch.group(0)!.trim();
    }

    // ถ้าไม่มี code block ให้ใช้ text ตรงๆ
    return text.trim();
  }
}
