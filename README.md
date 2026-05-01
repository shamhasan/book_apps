# 📚 Book Management GAS App

> Sistem manajemen inventaris buku berbasis mobile dengan otomatisasi ISBN dan sinkronisasi data real-time menggunakan infrastruktur serverless berbasis Google Sheets.

---

## 🌟 Ringkasan

Aplikasi ini dirancang untuk mencatat, melacak, dan mengelola inventaris buku secara efisien — baik untuk perpustakaan pribadi maupun organisasi. Dengan fitur *Smart Auto-Fill via ISBN*, pengguna cukup memindai barcode buku dan semua detail terisi otomatis tanpa perlu mengetik manual.

---

## 🛠️ Tech Stack

| Layer | Teknologi | Peran |
|---|---|---|
| **Frontend** | Flutter (Dart) | UI lintas platform yang responsif |
| **State Management & Routing** | GetX | Reaktivitas UI & navigasi tanpa boilerplate |
| **Backend Utama** | Google Apps Script + Google Sheets | REST API endpoint + database tabular serverless |
| **Backend Sekunder** | Google Books API | Pengambilan detail buku otomatis via ISBN |
| **HTTP Client** | Dio | Request HTTP efisien dengan konfigurasi global |
| **Error Handling** | Dartz (`Either<L, R>`) | Functional programming untuk penanganan error yang rapi |
| **Keamanan Kredensial** | flutter_dotenv | Environment variables agar secret key tidak hardcoded |

---

## 🏗️ Arsitektur: Clean Architecture + MVVM

Aplikasi ini menerapkan **Clean Architecture** dengan pola **Model-View-ViewModel (MVVM)**, memastikan lapisan UI sepenuhnya terpisah dari logika bisnis dan manajemen data.

```
lib/
├── model/          # Domain Layer — BookItem (Single Source of Truth)
├── screens/        # View Layer — UI murni, tanpa logika bisnis
├── controllers/    # ViewModel Layer — GetxController, state & business logic
└── services/       # Data Layer
    ├── api_service.dart          # HTTP Client (Dio) + injeksi Secret Key
    ├── book_data_source.dart     # Raw API calls ke GAS
    ├── google_books_data_source.dart  # Raw API calls ke Google Books API
    └── book_repository.dart     # Agregasi DataSource → metode bersih untuk Controller
```

---

## ⚙️ Rekayasa Backend: Google Apps Script

Karena GAS hanya mendukung `doGet` dan `doPost`, aplikasi ini menggunakan pola **Action Router** yang cerdas:

- **READ** → HTTP `GET` konvensional
- **CREATE / UPDATE / DELETE** → HTTP `POST` dengan parameter `action` di dalam payload JSON

**Contoh payload POST:**
```json
{
  "action": "create",
  "title": "Clean Code",
  "author": "Robert C. Martin",
  "category": "Programming",
  "year": 2008
}
```

GAS membaca `action`, mengeksekusi operasi yang sesuai di Google Sheets, lalu mengembalikan Auto-Increment ID dan `status: success` ke Flutter.

---

## 🔄 Alur Eksekusi: Simpan Buku

```
[UI Form] → [Controller: bungkus data jadi BookItem]
         → [Repository: forward ke DataSource]
         → [DataSource: serialize ke JSON, kirim HTTP POST via ApiService]
         → [GAS: validasi secret key → tulis ke Google Sheet]
         → [GAS: balas { status: "success", id: <new_id> }]
         → [Layar kembali ke beranda]
```

---

## ✨ Fitur Unggulan

### 📷 Smart Auto-Fill via ISBN
Pindai barcode buku menggunakan kamera. `GoogleBooksDataSource` menangkap ISBN, mengambil data dari Google Books API, dan Controller otomatis mengisi kolom Judul, Penulis, Tahun, dan Halaman.

### 🎨 UI Dinamis & Adaptif
- Widget `Wrap` memastikan chip kategori mengalir secara alami.
- `SingleChildScrollView` mencegah *Bottom Overflow* saat keyboard perangkat muncul.

### 🔴 Status Buku Visual
Dropdown status (Tersedia, Dipinjam, Rusak/Hilang) dipetakan dengan `Map<Color, String>`, memberikan indikator warna intuitif untuk meningkatkan UX.

---

## 🚀 Memulai

### Prasyarat
- Flutter SDK `>=3.0.0`
- Akun Google (untuk Google Sheets & GAS deployment)
- Google Books API Key

### Instalasi

```bash
# Clone repositori
git clone https://github.com/username/book_management_gas_app.git
cd book_management_gas_app

# Install dependencies
flutter pub get

# Salin file environment
cp .env.example .env
```

### Konfigurasi `.env`

```env
GAS_URL=https://script.google.com/macros/s/YOUR_DEPLOYMENT_ID/exec
GAS_SECRET_KEY=your_secret_key_here
GOOGLE_BOOKS_API_KEY=your_google_books_api_key
```

### Deploy Google Apps Script
1. Buka [Google Apps Script](https://script.google.com) dan buat project baru.
2. Salin kode dari folder `/gas` ke editor GAS.
3. Deploy sebagai **Web App** (akses: *Anyone*).
4. Salin URL deployment ke file `.env`.

### Jalankan Aplikasi

```bash
flutter run
```

---

## 📦 Dependencies Utama

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6          # State management & routing
  dio: ^5.4.0          # HTTP client
  dartz: ^0.10.1       # Functional programming (Either)
  flutter_dotenv: ^5.1.0  # Environment variables
```

---

## 👤 Project Owner

**shamhasan**

---

## 📄 Lisensi

Didistribusikan di bawah lisensi MIT. Lihat [`LICENSE`](LICENSE) untuk informasi lebih lanjut.

---

<p align="center">
  Dibangun dengan ❤️ menggunakan Flutter + Google Apps Script
</p>