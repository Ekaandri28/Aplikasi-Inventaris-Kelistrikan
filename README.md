# Android Electrical Inventory

Aplikasi Inventaris Peralatan Kelistrikan berbasis **Flutter** dengan arsitektur **MVVM (Model-View-ViewModel)** dan integrasi **FastAPI Backend**.

![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgray)
![Flutter](https://img.shields.io/badge/Flutter-3.16%2B-02569B)
![Dart](https://img.shields.io/badge/Dart-3.13%2B-0xF05D0E)
![License](https://img.shields.io/badge/License-MIT-blue)

Aplikasi lengkap untuk mengelola inventaris barang elektronik dan peralatan kelistrikan dengan fitur peminjaman, pemeriksaan stok, dan dashboard analitik.

---

## 📱 Overview

**Android Electrical Inventory** adalah aplikasi mobile yang dirancang untuk membantu pengelolaan inventaris perangkat kelistrikan dalam organisasi atau perusahaan. Aplikasi ini menggabungkan arsitektur MVVM lokal dengan backend FastAPI untuk skalabilitas dan data yang konsisten.

### 🎯 Tujuan
- Memantau stok barang electrive dalam real-time
- Mengelola peminjaman dan pengembalian barang
- Melacak riwayat aktivitas inventaris
- Mengintegrasikan data ke sistem backend FastAPI

### 👥 Target Pengguna
- Pengelola gudang/stok
- Petugas peminjaman barang
- Kepala ruangan/lemari
- Admin sistem

---

## 🏗️ Arsitektur

Aplikasi menggunakan kombinasi arsitektur modern:

### 1. **MVVM Pattern** (Di dalam Flutter)
- **Model**: Pydantic models (FastAPI) + Dart models (Local)
- **ViewModel**: Logika bisnis menggunakan `GetX` state management
- **View**: Widget Flutter yang menampilkan data

### 2. **Full-Stack Integration**
- **Frontend**: Aplikasi Flutter (Mobile + Web)
- **Backend**: FastAPI (Python) - Sudah dibuat di `fastapi_mvvm/`
- **Database**: Firebase Firestore + FastAPI In-memory/Database

### 3. **Data Flow**
```
Flutter UI → GetX Controller → Repository Layer → Firebase/FastAPI → Response UI
```

---

## 📦 Teknologi & Dependencies

### Bahasa & Framework
| Teknologi | Versi | Tujuan |
|-----------|-------|--------|
| Flutter | ^3.16 | Framework UI |
| Dart | ^3.13 | Bahasa pemrograman |
| GetX | ^4.7.3 | State management & navigasi |

### Library Pendukung
| Library | Versi | Fitur |
|---------|-------|-------|
| firebase_core | ^5.2.0 | Inisialisasi Firebase |
| cloud_firestore | ^7.2.0 | Database NoSQL real-time |
| firebase_auth | ^7.1.0 | Otentikasi pengguna |
| google_sign_in | ^7.2.0 | Login dengan Google |
| mobile_scanner | ^7.5.0 | Scanner barcode/QRIS |
| pdf | ^3.13.1 | Generate laporan PDF |
| signature | ^6.4.0 | Tanda tangan digital |
| printing | ^5.15.1 | Print dokumen |
| fastapi_integration | - | Integrasi dengan Backend |

### FastAPI Backend (Sudah Dibuat)
- `fastapi_mvvm/` - Proyek FastAPI MVVM terpisah
- Endpoint: `/api/v1/items/` (CRUD barang)
- OpenAPI: `openapi.json`
- Model: BarangModel, BarangCreateModel, BarangUpdateModel

---

## 📁 Struktur Proyek

```
android_electrical_inventory/
├── lib/
│   ├── app/
│   │   ├── core/           # Core constants, themes, routes
│   │   ├── data/           # Data layer (repositories, providers, models)
│   │   │   ├── models/     # Dart models (barang, ruangan, lemari, dll)
│   │   │   ├── providers/  # Firebase & API providers
│   │   │   └── repositories/ # Data repositories
│   │   ├── modules/        # MVVM modules (barang, ruangan, lemari, dll)
│   │   │   ├── controllers/ # GetX Controllers (ViewModel)
│   │   │   ├── views/      # Flutter Views (UI)
│   │   │   ├── bindings/   # GetX Bindings
│   │   │   └── styles/     # Widget styles
│   │   ├── routes/         # App routing (app_pages.dart, app_routes.dart)
│   │   └── main.dart       # Entry point aplikasi
│   └── ...                 # Config files
├── fastapi_mvvm/           # Backend FastAPI MVVM (BARU)
│   ├── app/
│   ├── openapi.json        # API Documentation
│   └── README.md           # FastAPI Documentation
├── pubspec.yaml            # Dependencies Flutter
├── firebase_options.dart   # Firebase configuration
└── README.md               # This file (Project Overview)
```

### Modul Utama (di `lib/app/modules/`)
| Modul | Fitur Utama |
|-------|-------------|
| **barang** | Manajemen barang electrive (CRUD, stok, kategori) |
| **ruangan** | Manajemen ruangan/lokasi penyimpanan |
| **lemari** | Manajemen lemari/pengelompokan barang |
| **home** | Dashboard utama dengan statistik |
| **isi_ruangan** | Isi detail ruangan beserta barang |
| **keranjang** | Antrian peminjaman barang |
| **peminjam** | Data peminjam dan riwayat |
| **scan** | Fungsi scan barcode/QR code |
| **formulir_peminjaman** | Formulir peminjaman barang |
| **detail_lemari** | Detail informasi lemari tertentu |
| **profil** | Profil pengguna dan setting |

---

## 🚀 Fitur Utama

### ✅ Fungsionalitas Utama
- **Stok Management**: Pantau stok barang real-time, filter stok rendah
- **Peminjaman Barang**: Formulir peminjaman dengan antrian (keranjang)
- **Riwayat**: Lihat sejarah peminjaman dan pengembalian
- **Scanner**: Scan barcode/QR code untuk identifikasi barang
- **Laporan PDF**: Generate laporan stok dan peminjaman
- **Autentikasi**: Login dengan Google/Firebase Authentication

### 📊 Dashboard (Home)
- Statistik total barang, stok rendah, peminjaman aktif
- Item populer terakhir
- Aktivitas terbaru (recent activity)
- Grafik distribusi per kategori

### 🏢 Manajemen Ruangan & Lemari
- Daftar ruangan dalam organisasi
- Struktur lemari per ruangan
- Penempatan barang dalam lemari

### 👥 Data Peminjam
- Data lengkap peminjam barang
- Riwayat peminjaman per pengguna
- Status pengembalian (return status)

---

## 🛠️ Cara Menjalankan Aplikasi

### Prasyarat
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (versi ^3.16)
- [Dart SDK](https://dart.dev/get-dart) (versi ^3.13)
- [Firebase Project] already configured
- [FastAPI Backend] running (opsional, untuk integrasi)

### 1. Clone Repository
```bash
git clone https://github.com/muh-eka-andri-setiawan/android_electrical_inventory.git
cd android_electrical_inventory
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Konfigurasi Firebase
1. Dapatkan `google-services.json` untuk Android
2. Dapatkan `GoogleService-Info.plist` untuk iOS
3. Letakkan di `android/app/` dan `ios/Runner/`
4. Jalankan: `flutterfire configure` (jika belum terauto)

### 4. Jalankan Aplikasi
```bash
# Mode development
flutter run

# Atu untuk specific platform
flutter run -d android
flutter run -d ios
```

### 5. Build untuk Release
```bash
flutter build apk --release    # Android
flutter build ipa --release    # iOS
```

### 🐬 Atau Jalankan FastAPI Backend (Opsional)
```bash
# Untuk testing integrasi dengan API
cd fastapi_mvvm
uvicorn app.main:app --reload

# Atau dengan host publik
ngrok http 8000
```

---

## 🔗 Integrasi FastAPI Backend

Backend FastAPI sudah dipisahkan di folder `fastapi_mvvm/` dan bisa terintegrasi ke aplikasi Flutter sebagai berikut:

### Konfigurasi Base URL
```dart
// lib/app/core/constants/api_constants.dart
class ApiConstants {
  static const String baseUrl = 'http://10.0.2.2:8000'; // Emulator Android
  // static const String baseUrl = 'http://10.0.0.1:8000'; // Device real
  // static const String baseUrl = 'http://IP_SERVER:8000'; // Production server
}
```

### Endpoint yang Tersedia
| Endpoint | Method | Deskripsi | Flutter Integration |
|----------|--------|-----------|---------------------|
| `/api/v1/items/` | GET | Get all barang | `GET http://baseUrl/api/v1/items/` |
| `/api/v1/items/` | POST | Create barang | `POST http://baseUrl/api/v1/items/` json {nama, kode, stok, ...} |
| `/api/v1/items/{id}` | GET | Get barang by ID | `GET http://baseUrl/api/v1/items/1` |
| `/api/v1/items/{id}` | PUT | Update barang | `PUT http://baseUrl/api/v1/items/1` json {stok, kategori, ...} |
| `/api/v1/items/{id}` | DELETE | Delete barang | `DELETE http://baseUrl/api/v1/items/1` |
| `/api/v1/items/low-stock` | GET | Filter low stock | `GET http://baseUrl/api/v1/items/low-stock?threshold=5` |

### Mapping Model Flutter ↔ FastAPI

| Field | Flutter Model | FastAPI Model |
|-------|--------------|---------------|
| id | int | int |
| nama | String | str |
| kode | String | str |
| deskripsi | String | Optional[str] |
| kategori | String | Optional[str] |
| stok | int | int |
| lokasi | String | Optional[str] |
| created_at | DateTime | datetime |
| updated_at | DateTime | datetime |

### Cara Integrasi di Repository Layer
```dart
// lib/app/data/repositories/barang_repository.dart
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:electrical_inventory/api_constants.dart';

class BarangRepository {
  final String baseUrl = ApiConstants.baseUrl;

  Future<List<BarangModel>> getAllBarang() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/items/'),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => BarangModel.fromJson(json)).toList();
    }
    throw Exception('Gagal load barang');
  }

  // ... endpoint lain
}
```

---

## 📱 Screens & Views

Aplikasi memiliki lebih dari 12 halaman utama:

| Nama Halaman | Kode | Deskripsi |
|-------------|------|-----------|
| **HomeView** | `lib/app/home/` | Dashboard utama dengan statistik |
| **BarangView** | `lib/app/modules/barang/` | Halaman daftar dan CRUD barang |
| **RuanganView** | `lib/app/modules/ruangan/` | Daftar ruangan organisasi |
| **LemariView** | `lib/app/modules/lemari/` | Manajemen struktur lemari |
| **KeranjangView** | `lib/app/modules/keranjang/` | Antrian peminjaman aktif |
| **PeminjamView** | `lib/app/modules/peminjam/` | Data lengkap peminjam |
| **ScanView** | `lib/app/modules/scan/` | Fungsi scan barcode/QR |
| **FormulirPeminjamanView** | `lib/app/modules/formulir_peminjaman/` | Form peminjaman baru |
| **IsiRuanganView** | `lib/app/modules/isi_ruangan/` | Isi detail ruangan |
| **ProfilView** | `lib/app/profil/` | Profil pengguna & setting |
| **DetailLemariView** | `lib/app/modules/detail_lemari/` | Detail lemari tertentu |
| **DetailUnitLemariView** | `lib/app/modules/detail_unit_lemari/` | Detail unit lemari |

Setiap halaman dilengkapi dengan:
- **View**: Flutter Widget
- **Controller**: GetX Controller (ViewModel)
- **Binding**: GetX Binding untuk init data
- **Style**: Widget styling konsisten

---

## 👥 State Management (GetX)

Aplikasi menggunakan **GetX** untuk state management dengan pola:

```
View (Flutter Widget) ←→ Controller (GetX Obx)
```

### Manfaat Menggunakan GetX
- ⚡ Lightweight (tidak butuh MaterialApp navigatorKey)
- 🗑️ Otomasi dispose memory
- 🔄 Auto routing & parameters
- 📊 Reactive programming built-in
- 🔐 Helpers built-in (shared preferences, dialog, getx)

### Contoh Kontroller Struktur
```dart
// lib/app/modules/barang/controllers/barang_controller.dart
import 'package:get/get.dart';
import 'package:electrical_inventory/app/modules/barang/models/barang_model.dart';

class BarangController extends GetxController {
  var isLoading = false.obs;
  var barangList = <BarangModel>[].obs;
  var isSearching = false.obs;
  
  // CRUD methods
  Future<void> fetchBarang() async { ... }
  Future<void> createBarang(BarangModel barang) { ... }
  Future<void> updateBarang(BarangModel barang) { ... }
  Future<void> deleteBarang(int id) { ... }
}
```

---

## 📦 Dependencies Utama (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  get: ^4.7.3                      # State management
  mobile_scanner: ^7.5.0           # QR/Barcode scanner
  firebase_core: ^5.2.0            # Firebase core
  cloud_firestore: ^7.2.0          # Realtime database
  firebase_auth: ^7.1.0            # Authentication
  google_sign_in: ^7.2.0           # Google login
  firebase_messaging: ^17.1.0      # Push notifications
  flutter_local_notifications: ^23.0.4 # Local notifications
  signature: ^6.4.0                # Tanda tangan
  pdf: ^3.13.1                     # PDF generation
  printing: ^5.15.1                # Print functionality
  freezed_annotation: ^3.1.0       # Code generation annotation
  json_annotation: ^4.12.0         # JSON annotation
  flutter_secure_storage: ^11.2.0  # Secure storage
  http: ^1.2.0                     # HTTP client (FastAPI integration)
```

### Development Dependencies
```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  build_runner: ^2.17.1        # Code generation
  freezed: ^4.0.3             # Freezed code generation
  json_serializable: ^6.15.2 # JSON serialization
  flutter_launcher_icons: ^0.14.4 # App icon generator
```

---

## 🧪 Testing

### Unit & Widget Test
```bash
flutter test
```

### Test Coverage
- **Repository Layer**: Test mock data dan API response
- **Controller Layer**: Test GetX state changes
- **UI Layer**: Test widget tree dan user interaction

### Menjalankan Test
```bash
flutter test --coverage      # Dengan coverage report
flutter test test/            # Jalankan test spesifik
```

---

## 📸 Screenshot & Assets

### Assets yang Tersedia
```
assets/
└── images/
    ├── app_icon.png          # App icon (1024x1024)
    ├── splash_screen.png     # Splash screen image
    ├── background.jpg        # Background image
    └── icons/                # Icon inline
```

### Generated Assets
- `flutter pub get` akan generate assets secara otomatis
- `flutter_launcher_icons` generate app icon untuk Android/iOS

---


---

## 📞 Kontak & Informasi

### Developer
- **Nama**: Muh Eka Andri Setiawan
- **Proyek**: Android Electrical Inventory
- **Arsitektur**: MVVM Pattern dengan FastAPI Backend
- **Versi**: 1.0.0+1

### Referensi
- **Flutter Documentation**: https://docs.flutter.dev/
- **FastAPI MVVM**: `fastapi_mvvm/` folder
- **Firebase Docs**: https://firebase.google.com/docs
- **GetX Docs**: https://getx.tech/

### Lisensi
```
MIT License

Copyright (c) 2026 Muh Eka Andri Setiawan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
```

---

## 🙏 Acknowledgments

- Tim Flutter untuk framework yang amazing
- FastAPI team untuk backend yang cepat dan elegan
- Firebase untuk infrastruktur backend yang handal
- Komunitas GetX untuk state management yang intuitive
- Semua kontributor dan tester beta

---

**⚡ Catatan Penting**: Proyek ini terdiri dari dua bagian utama:
1. **Aplikasi Flutter** (`lib/`, `pubspec.yaml`, `firebase_options.dart`)
2. **Backend FastAPI** (`fastapi_mvvm/`, `openapi.json`, `README.md`)

Kedua komponen ini bekerja bersama untuk menyediakan solusi lengkap inventaris barang electrive yang scalable dan modern.

## 🚧 Known Issues & Limitations

### ⚠️ Current Limitations (Sedang Dikerjakan)
| # | Fitur | Status | Deskripsi |
|---|-------|--------|-----------|
| 1 | **FastAPI Backend - Database** | 🔴 Sedang Dikerjakan | Masih menggunakan in-memory storage, belum terintegrasi dengan PostgreSQL produksi. Data hilang saat restart server. |
| 2 | **Authentication** | 🔴 Sedang Dikerjakan | SMS OTP belum diimplementasi, hanya ada Google Sign-In via Firebase. Tidak ada email/password local auth. |
| 3 | **Offline Mode** | 🟡 Belum Semi | Fitur offline terbatas, membutuhkan koneksi internet untuk sync data ke Firebase Firestore. Tidak bisa bekerja sepenuhnya tanpa internet. |
| 4 | **Image Upload** | 🟡 Belum Semi | Belum ada fitur upload foto barang ke Firebase Storage. Gambar hanya tersimpan sebagai teks/kode di model. |
| 5 | **Role-Based Access** | 🟡 Belum Diawali | Belum ada sistem peran (admin/petugas/pengguna) yang ter-detail. Semua user memiliki akses sama. |

### 🛠️ Teknis Debt
- **Performance**: In-memory database tidak skalabel untuk production dengan banyak user
- **Data Persistence**: Tidak ada backup otomatis, data bergantung pada Firebase Firestore status
- **Error Handling**: Error handling di beberapa endpoint masih minimal

### 🌐 Integrasi FastAPI
- **Backend**: FastAPI MVVM masih menggunakan storage sementara (in-memory)
- **Deployment**: Belum di-deploy ke production server, hanya running lokal untuk testing
- **Versioning**: API belum versi, semua endpoint di bawah `/api/v1/`

### 🔜 Planned Features

Fitur Prioritas Tinggi (High Priority)
- [ ] **Integrasi database PostgreSQL ke FastAPI** - Migrasi dari in-memory ke database relasional produksi
- [ ] **Sistem otentikasi email/phone verification** - Menambah fitur registrasi/login dengan email dan verifikasi OTP

Fitur Prioritas Menengah (Medium Priority)
- [ ] **Mode offline dengan lokal database (SQLite/Hive)** - Memungkinkan penggunaan aplikasi tanpa koneksi internet, sync saat kembali online
- [ ] **Upload foto barang ke Firebase Storage** - Fitur menambah foto barang ke storage cloud
- [ ] **Notifikasi push** - Notifikasi untuk status peminjaman (pending, diterima, keterlambatan)

Fitur Prioritas Rendah (Low Priority)
- [ ] **Export data ke Excel/CSV** - Membuat laporan stok dan peminjaman bisa diedit di Excel
- [ ] **Multi-user role management** - Sistem peran: Admin (full access), Petugas (CRUD barang), Pengguna (lihat dan pinjam saja)
- [ ] **Grafik & statistik lebih lanjut** - Chart distribusi barang per kategori, tren peminjaman bulanan
- [ ] **Pencarian filter lanjut** - Filter kombinasi kategori + stok rendah + ruangan tertentu

## 📊 Progress Overview (Status Proyek Saat Ini)

| Komponen | Persentase | Catatan |
|----------|------------|---------|
| **Arsitektur MVVM** | 95% | Semua 12 modul sudah dibuat dengan struktur yang rapi |
| **Fitur CRUD** | 85% | CRUD barang sudah kerja, perlu database permanen |
| **Firebase Integration** | 80% | Auth (Google) + Firestore kerja, perlu fitur tambahan |
| **UI Views** | 90% | 12 halaman utama sudah desain dan diimplementasikan |
| **State Management** | 95% | GetX terintegrasi sempurna di seluruh controller |
| **Backend FastAPI** | 60% | CRUD endpoint kerja, perlu DB integration dan auth |
| **Testing** | 40% | Test case basic sudah running, belum comprehensive |
| **Documentation** | 85% | README.md dan openapi.json sudah comprehensive |

## 🎯 Apa yang Perlu Dikerjakan Selanjutnya (Next Steps)

### 1. **Sprint 1 - Foundation (1-2 minggu)**
   - [ ] Integrasi PostgreSQL ke FastAPI
   - [ ] Migrasi model data dari in-memory ke PostgreSQL
   - [ ] Update Flutter repository layer untuk koneksi ke DB baru

### 2. **Sprint 2 - Authentication (1 minggu)**
   - [ ] Implementasi email/password authentication
   - [ ] Tambah SMS OTP optional
   - [ ] Update Firebase Auth konfigurasi

### 3. **Sprint 3 - Fitur Produksi (2-3 minggu)**
   - [ ] Offline mode dengan SQLite lokal
   - [ ] Image upload ke Firebase Storage
   - [ ] Role-based access control

### 4. **Sprint 4 - QOL Features (1 minggu)**
   - [ ] Export ke Excel/CSV
   - [ ] Notifikasi push
   - [ ] Grafik statistik

⚡ Catatan: Proyek ini dalam perembangan aktif. Status di atas mencerminkan progress hingga Desember 2026. Setiap fitur yang masih ditandai `[ ]` atau `🔴`/`🟡` akan menjadi target utama pengembangan selanjutnya sebelum aplikasi siap untuk production dan distribusi ke user akhir.
