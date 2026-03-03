// ======================================================
// dio_client.dart — HTTP Client Configuration
// สร้าง Dio instance พร้อม Interceptors สำหรับ:
//   1. แนบ API Key จาก .env เป็น query parameter
//   2. Log request/response สำหรับ debug
// ======================================================

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Factory class สำหรับสร้าง Dio instance ที่ configure แล้ว
abstract class DioClient {
  /// สร้าง Dio instance พร้อม base options และ interceptors
  static Dio create() {
    final baseUrl = dotenv.env['GEMINI_BASE_URL'] ??
        'https://generativelanguage.googleapis.com/v1beta';

    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // เพิ่ม interceptors ตามลำดับ
    dio.interceptors.addAll([
      _ApiKeyInterceptor(),
      _LoggingInterceptor(),
    ]);

    return dio;
  }
}

/// Interceptor สำหรับแนบ API Key จาก .env ในทุก request
/// ใช้ query parameter ?key=... ตาม Gemini API spec
class _ApiKeyInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    // ดึง API Key จาก environment variables (ห้าม hardcode)
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

    if (apiKey.isEmpty) {
      // บันทึก warning ถ้าไม่พบ API Key
      print('[DioClient] คำเตือน: ไม่พบ GEMINI_API_KEY ใน .env');
    }

    // แนบ key เป็น query parameter ตาม Gemini REST API
    options.queryParameters['key'] = apiKey;
    handler.next(options);
  }
}

/// Interceptor สำหรับ log request และ response ระหว่าง development
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    print('[DioClient] Request: ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    print(
      '[DioClient] Response: ${response.statusCode} '
      '${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    print(
      '[DioClient] Error: ${err.type} — ${err.message} '
      '(${err.requestOptions.uri})',
    );
    handler.next(err);
  }
}
