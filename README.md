# Eco & Allergy Scanner

> **แอปสแกนส่วนผสมและประเมินความปลอดภัยด้วย AI**

แอปพลิเคชัน Flutter ที่ใช้ On-device OCR (ML Kit) สแกนฉลากผลิตภัณฑ์ แล้วส่งข้อมูลไปวิเคราะห์ผ่าน Gemini API เพื่อตรวจหาสารก่อแพ้ สารอันตราย และผลกระทบต่อสิ่งแวดล้อม พร้อมเก็บประวัติแบบ Offline-First

---

## สารบัญ

1. [Tech Stack](#tech-stack)
2. [สถาปัตยกรรม Clean Architecture](#สถาปัตยกรรม-clean-architecture)
3. [โครงสร้างโฟลเดอร์](#โครงสร้างโฟลเดอร์)
4. [การติดตั้งและรัน](#การติดตั้งและรัน)
5. [Code Generation](#code-generation)
6. [Environment Variables](#environment-variables)
7. [การทดสอบ](#การทดสอบ)
8. [สี และ Theme](#สี-และ-theme)

---

## Tech Stack

| หมวดหมู่ | แพ็กเกจ |
|---|---|
| State Management | `flutter_bloc`, `bloc` |
| Dependency Injection | `get_it` |
| Functional Programming | `dartz` |
| Routing | `auto_route` |
| Data Models | `freezed`, `json_serializable` |
| Network | `dio`, `flutter_dotenv` |
| Relational DB | `drift` (SQLite) |
| Cache | `hive` |
| Local Settings | `shared_preferences` |
| On-device ML (OCR) | `google_mlkit_text_recognition` |
| Image | `image_picker` |
| Fonts | `google_fonts` (Sarabun) |
| Testing | `flutter_test`, `mocktail`, `integration_test` |

---

## สถาปัตยกรรม Clean Architecture

แอปนี้แบ่งออกเป็น **3 ชั้น (Layers)** ที่แยกความรับผิดชอบกันอย่างชัดเจน:

```
┌─────────────────────────────────────────────────────┐
│                 Presentation Layer                  │
│  (Screens, BLoCs: ScannerBloc, AnalyzerBloc)        │
│  ไม่รู้จัก Data Source โดยตรง ติดต่อผ่าน UseCase    │
├─────────────────────────────────────────────────────┤
│                   Domain Layer                      │
│  (Entities, Repository Interfaces, UseCases)        │
│  เป็น Pure Dart ไม่ขึ้นกับ Framework ใดๆ            │
├─────────────────────────────────────────────────────┤
│                    Data Layer                       │
│  (Repository Impl, Remote: Gemini, Local: Drift+Hive)│
│  จัดการ Data Source ทั้งหมดและ mapping               │
└─────────────────────────────────────────────────────┘
```

### หลักการสำคัญ

- **Dependency Rule:** ลูกศรชี้เข้าหา Domain เท่านั้น — Domain ไม่รู้จัก Data หรือ Presentation
- **Either<Failure, T>:** UseCase คืนค่าผ่าน `dartz.Either` เพื่อจัดการ Error อย่างปลอดภัย
- **Repository Pattern:** Domain กำหนด Interface, Data Layer implement ให้
- **Offline-First:** ตรวจ Hive Cache ก่อน → Gemini API → บันทึก Drift → แสดงผล

---

## โครงสร้างโฟลเดอร์

```
lib/
├── main.dart                          # Entry point — โหลด .env และ GetIt
├── app.dart                           # MaterialApp + Router + BlocProviders
├── injection_container.dart           # GetIt service locator setup
│
├── core/                              # ส่วนกลางที่ทุก Layer ใช้ร่วมกัน
│   ├── constants/
│   │   ├── app_colors.dart            # Eco-friendly color palette
│   │   ├── app_strings.dart           # ข้อความภาษาไทย/อังกฤษ
│   │   └── app_theme.dart             # ThemeData + GoogleFonts.sarabun
│   ├── error/
│   │   └── failures.dart              # Failure classes (ServerFailure, CacheFailure)
│   ├── network/
│   │   └── dio_client.dart            # Dio instance + Interceptors
│   ├── router/
│   │   ├── app_router.dart            # @AutoRouterConfig
│   │   └── app_router.gr.dart         # [auto-generated]
│   └── usecase/
│       └── usecase.dart               # Base UseCase abstract class
│
├── domain/                            # Pure Business Logic — ไม่ขึ้นกับ Framework
│   ├── entities/
│   │   └── ingredient_entity.dart     # IngredientEntity (Equatable)
│   ├── repositories/
│   │   └── ingredient_repository.dart # Abstract interface
│   └── usecases/
│       └── analyze_ingredient_usecase.dart  # Either<Failure, IngredientEntity>
│
├── data/                              # ดึงและจัดเก็บข้อมูล
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── drift/
│   │   │   │   ├── app_database.dart  # Drift DB + Tables + DAOs
│   │   │   │   └── app_database.g.dart  # [auto-generated]
│   │   │   └── hive/
│   │   │       └── ingredient_cache_box.dart  # Hive MD5 cache
│   │   └── remote/
│   │       └── gemini_remote_datasource.dart  # Dio → Gemini API
│   ├── models/
│   │   ├── ingredient_response.dart      # @freezed data class
│   │   └── ingredient_response.freezed.dart  # [auto-generated]
│   └── repositories/
│       └── ingredient_repository_impl.dart  # implements IngredientRepository
│
└── presentation/                      # UI ทั้งหมด
    ├── bloc/
    │   ├── scanner/
    │   │   ├── scanner_bloc.dart       # จัดการ OCR scanning
    │   │   ├── scanner_event.dart
    │   │   └── scanner_state.dart      # Initial/Scanning/ScanSuccess/ScanError
    │   └── analyzer/
    │       ├── analyzer_bloc.dart      # จัดการ Gemini analysis
    │       ├── analyzer_event.dart
    │       └── analyzer_state.dart     # Loading/AnalyzedSuccess/Error
    ├── screens/
    │   ├── home/
    │   │   ├── home_screen.dart        # รายการประวัติ + Hero animation
    │   │   └── widgets/
    │   │       └── ingredient_record_card.dart
    │   ├── scanner/
    │   │   └── scanner_screen.dart     # Camera/Gallery + ML Kit OCR
    │   ├── ingredient_form/
    │   │   └── ingredient_form_screen.dart  # Form ตรวจสอบข้อความ + validation
    │   ├── result/
    │   │   └── result_screen.dart      # AnimatedContainer safety card
    │   └── detail/
    │       └── detail_screen.dart      # Hero destination + Drift record
    └── widgets/
        ├── safety_card.dart            # AnimatedContainer สีตามระดับความปลอดภัย
        └── loading_overlay.dart        # Overlay ขณะโหลด

test/
├── unit/
│   └── analyzer_bloc_test.dart        # Mocktail: Loading → AnalyzedSuccess
└── widget/
    └── ingredient_form_screen_test.dart  # Form validation test

integration_test/
└── e2e_test.dart                      # End-to-End: Scan → Analyze → Save → Verify
```

---

## การติดตั้งและรัน

### ความต้องการเบื้องต้น

- Flutter SDK >= 3.5.0
- Dart SDK >= 3.5.0
- Android Studio / VS Code
- บัญชี Google AI Studio (สำหรับ Gemini API Key)

### ขั้นตอน

```bash
# 1. โคลน Repository
git clone <repo-url>
cd exam_anas

# 2. สร้างไฟล์ .env จาก template
cp .env.example .env
# แก้ไข .env แล้วใส่ GEMINI_API_KEY ของคุณ

# 3. ติดตั้ง dependencies
flutter pub get

# 4. รัน Code Generator
dart run build_runner build --delete-conflicting-outputs

# 5. รันแอป
flutter run
```

---

## Code Generation

แอปนี้ใช้ build_runner สำหรับ generate code อัตโนมัติ:

```bash
# รัน generator ครั้งเดียว
dart run build_runner build --delete-conflicting-outputs

# รัน watch mode ระหว่างพัฒนา
dart run build_runner watch --delete-conflicting-outputs
```

ไฟล์ที่ถูก generate อัตโนมัติ (ห้ามแก้ไขด้วยมือ):
- `*.gr.dart` — auto_route routes
- `*.freezed.dart` — Freezed data classes
- `*.g.dart` — json_serializable + Drift + Hive adapters

---

## Environment Variables

สร้างไฟล์ `.env` ที่ root ของโปรเจกต์ (ห้าม commit ไฟล์นี้ขึ้น Git):

```env
# Gemini API Key จาก https://aistudio.google.com/
GEMINI_API_KEY=your_api_key_here

# Base URL ของ Gemini API
GEMINI_BASE_URL=https://generativelanguage.googleapis.com/v1beta

# ชื่อ Model ที่ใช้
GEMINI_MODEL=gemini-1.5-flash
```

**หมายเหตุ:** ไฟล์ `.env` ถูก include ใน `pubspec.yaml` assets เพื่อให้ `flutter_dotenv` โหลดได้ แต่ควรเพิ่ม `.env` ลงใน `.gitignore` เสมอ

---

## การทดสอบ

```bash
# Unit Tests (BLoC state transitions)
flutter test test/unit/

# Widget Tests (Form validation)
flutter test test/widget/

# Integration Tests (End-to-End)
flutter test integration_test/e2e_test.dart
```

### Testing Pyramid

```
         /\
        /IT\       Integration Tests — E2E flow
       /────\
      / WT   \     Widget Tests — Form validation
     /────────\
    /    UT    \   Unit Tests — BLoC + UseCase logic
   /────────────\
```

---

## สี และ Theme

แอปใช้ **Eco-friendly Minimalist Palette**:

| ชื่อสี | Hex | ใช้สำหรับ |
|---|---|---|
| Sage Green | `#7C9A6E` | Primary / Safe indicator |
| Deep Forest | `#4A7C59` | Primary Dark |
| Soft Brown | `#8D6748` | Secondary / Warm accents |
| Cream White | `#FAF8F5` | Background |
| Warm Grey | `#9E9E9E` | Subtitle text |
| Warning Amber | `#F5A623` | Mild allergen indicator |
| Danger Red | `#D0021B` | Harmful chemical indicator |

ฟอนต์หลัก: **Sarabun** (via `GoogleFonts.sarabunTextTheme()`)

---

## ผู้พัฒนา

สร้างด้วย Clean Architecture + Flutter สำหรับการเรียนรู้และการพัฒนา Enterprise Applications
