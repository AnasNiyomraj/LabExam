// ======================================================
// main.dart — Entry Point ของแอปพลิเคชัน
// โหลด environment variables และเริ่มต้น dependency injection
// ก่อนรัน Flutter app
// ======================================================

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'injection_container.dart' as di;

Future<void> main() async {
  // ตรวจสอบให้ Flutter binding พร้อมก่อนรัน async code
  WidgetsFlutterBinding.ensureInitialized();

  // โหลด environment variables จากไฟล์ .env
  await dotenv.load(fileName: '.env');

  // เริ่มต้น Hive สำหรับ local cache
  await Hive.initFlutter();

  // ตั้งค่า dependency injection ผ่าน GetIt service locator
  await di.init();

  runApp(const EcoAllergyApp());
}

