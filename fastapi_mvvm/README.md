# FastAPI MVVM - Electrical Inventory Backend

![FastAPI](https://img.shields.io/badge/FastAPI-0.104.1-005571)
![Python](https://img.shields.io/badge/Python-3.14-3776AB)
![MVVM](https://img.shields.io/badge/Pattern-MVVM-blue)
![License](https://img.shields.io/badge/License-MIT-green)

Backend API untuk aplikasi **Android Electrical Inventory** dibangun dengan pattern **MVVM (Model-View-ViewModel)** menggunakan FastAPI.

---

## 📋 Overview

Proyek ini menyediakan RESTful API backend yang mengikuti pattern **MVVM** yang konsisten dengan struktur Flutter aplikasi. Tujuannya untuk memisahkan concerns antara data layer, business logic, dan presentation layer.

### 🎯 Fitur Utama
- **CRUD Operations**: Create, Read, Update, Delete barang electrive
- **Low Stock Filter**: Filter barang dengan stok di bawah threshold
- **Pydantic Models**: Validasi data otomatis dengan Pydantic v2
- **OpenAPI 3.1.0**: Dokumentasi otomatis melalui `openapi.json`
- **Test Coverage**: 8 test cases yang sudah diverifikasi

### 📱 Integrasi Flutter
API ini dirancang untuk diintegrasikan ke aplikasi Flutter dengan pola komunikasi:
- Base URL: `http://10.0.2.2:8000` (emulator) atau IP server
- Endpoint terstruktur di bawah `/api/v1/items/`
- Response format konsisten dengan model Pydantic

---

## 🏗️ Arsitektur MVVM

Proyek ini mengimplementasikan pattern MVVM dengan 3 lapisan utama:

| Lapisan | Tanggung Jawab | File |
|---------|---------------|------|
| **Model** | Struktur data & validasi | `app/models/barang_model.py` |
| **ViewModel** | Logika bisnis & transformasi data | `app/viewmodels/item_viewmodel.py` |
| **View** | Endpoint API & request/response | `app/views/item_views.py` |

### Alur Data
```
User Request → FastAPI View (Endpoint) → ViewModel (Business Logic) → Model (Pydantic) → Response
```

---

## 🚀 Cara Menjalankan

### 1. Prasyarat
- Python 3.14+
- FastAPI, Uvicorn, Httpx

### 2. Instalasi
```bash
# Clone atau akses direktori
cd fastapi_mvvm

# Install dependencies
pip install fastapi uvicorn httpx

# Atau dari requirements jika ada
pip install -r requirements.txt  # (create jika perlu)
```

### 3. Jalankan Server
```bash
# Mode development (dengan auto-reload)
uvicorn app.main:app --reload

# Atau specify host and port
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

### 4. Akses API
- **Swagger UI**: `http://localhost:8000/docs`
- **ReDoc**: `http://localhost:8000/redoc`
- **Health Check**: `http://localhost:8000/health`

---

## 🌐 API Endpoints

Semua endpoint berada di bawah prefix `/api/v1/items/`

| Method | Endpoint | Deskripsi | Response |
|--------|----------|-----------|----------|
| `GET` | `/` | Welcome message | `{"message": "..."}` |
| `GET` | `/health` | Health check | `{"status": "healthy"}` |
| `GET` | `/` | Get all items | `List[BarangModel]` |
| `POST` | `/` | Create new item | `BarangModel` (201) |
| `GET` | `/{id}` | Get item by ID | `BarangModel` |
| `PUT` | `/{id}` | Update item | `BarangModel` |
| `DELETE` | `/{id}` | Delete item | 204 No Content |
| `GET` | `/low-stock` | Filter low stock | `List[BarangModel]` |

### Contoh Request/Response

**Create Item:**
```http
POST /api/v1/items/
Content-Type: application/json

{
  "nama": "Catu Listrik",
  "kode": "BRG-001",
  "kategori": "Alat",
  "stok": 10
}
```

**Response:**
```json
{
  "id": 1,
  "nama": "Catu Listrik",
  "kode": "BRG-001",
  "kategori": "Alat",
  "stok": 10,
  "lokasi": null,
  "created_at": "2026-12-14T12:51:01.221065",
  "updated_at": "2026-12-14T12:51:01.221075"
}
```

---

## 🧪 Testing

Semua endpoint sudah divalidasi menggunakan `fastapi.testclient`.

### Jalankan Test Otomatis
```bash
python3 << 'PYEOF'
from fastapi.testclient import TestClient
from app.main import app
client = TestClient(app)

# Test semua endpoint
print("GET /:", client.get("/").status_code)
print("POST /items/:", client.post("/api/v1/items/", json={...}).status_code)
# ... test lainnya
PYEOF
```

### Hasil Test Terakhir
```
✅ GET /              → 200
✅ GET /health        → 200
✅ GET /api/v1/items/ → 200
✅ POST /api/v1/items/ → 201 (Created)
✅ GET /api/v1/items/1 → 200
✅ GET /low-stock     → 200
✅ PUT /api/v1/items/1 → 200
✅ DELETE /api/v1/items/1 → 204
```

---

## 📁 Struktur Proyek

```
fastapi_mvvm/
├── app/
│   ├── __init__.py
│   ├── main.py           # Entry point FastAPI
│   ├── models/           # Pydantic Models
│   │   ├── __init__.py
│   │   └── barang_model.py
│   ├── viewmodels/       # ViewModels (Business Logic)
│   │   ├── __init__.py
│   │   └── item_viewmodel.py
│   ├── views/            # API Endpoints (Views)
│   │   ├── __init__.py
│   │   └── item_views.py
│   └── config/           # Configuration
│       └── __init__.py
├── openapi.json          # OpenAPI 3.1.0 Specification
├── pytest.ini            # Test configuration
└── README.md             # This file
```

---

## ⚠️ Known Limitations & Future Improvements

### ✅ Sudah Terimplementasi
- [x] CRUD operations lengkap
- [x] OpenAPI documentation
- [x] MVVM pattern implementation
- [x] Test coverage basic
- [x] Model validasi Pydantic

### 🚧 Belum/Bisa Ditambahkan (Prioritas)

| Fitur | Prioritas | Deskripsi |
|-------|-----------|-----------|
| **Database Integration** | 🔴 Tinggi | Ganti in-memory storage dengan PostgreSQL/MySQL |
| **Authentication** | 🔴 Tinggi | Add JWT auth atau OAuth2 |
| **Pagination** | 🟡 Menengah | Tambah `skip`/`limit` untuk get all items |
| **Image Upload** | 🟡 Menengah | Support upload foto barang |
| **Rate Limiting** | 🟢 Rendah | Proteksi dari request berlebihan |
| **Dockerization** | 🟢 Rendah | Containerize untuk production |
| **API Versioning** | 🟢 Rendah | Support versi API multi |

### 💡 Saran untuk Project Manager
1. **Database**: Disarankan migrasi dari in-memory ke PostgreSQL untuk production
2. **Auth**: Tambahkan middleware authentication untuk melindungi endpoint
3. **Testing**: Tambah test case untuk edge cases dan validasi input
4. **Documentation**: Gunakan `openapi.json` untuk generate client Flutter otomatis

---

## 📞 Integrasi dengan Flutter Aplikasi

### Cara Koneksi
```dart
// Contoh konfigurasi di Flutter
const String baseUrl = 'http://10.0.2.2:8000'; // Emulator Android
// atau String baseUrl = 'http://IP_SERVER:8000'; // Production

final client = http.Client();

Future<List<BarangModel>> getBarang() async {
  final response = await client.get(
    Uri.parse('$baseUrl/api/v1/items/'),
  );
  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => BarangModel.fromJson(json)).toList();
  }
  throw Exception('Gagal load');
}
```

### Mapping Model
- **Flutter**: `lib/data/models/barang/barang_model.dart`
- **FastAPI**: `app/models/barang_model.py`
- **OpenAPI**: `openapi.json` (untuk code generation)

---

## 👥 Tim & Kontak

- **Developer**: FastAPI MVVM Implementation
- **Proyek**: Android Electrical Inventory
- **Arsitektur**: MVVM Pattern
- **Versi**: 1.0.0

---

**⚡ Catatan Penting**: File ini dibuat untuk memudahkan komunikasi dengan Project Manager dan tim pengembangan. Untuk detail teknis lebih lanjut, merujuk pada `openapi.json` dan struktur kode yang telah dibuat.
