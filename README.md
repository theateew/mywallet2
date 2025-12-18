# MyWallet - Personal Finance Manager 💰

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
</div>

## 📱 Tentang Aplikasi

MyWallet adalah aplikasi manajemen keuangan pribadi yang membantu pengguna melacak pemasukan dan pengeluaran dengan mudah. Aplikasi ini dibangun menggunakan Flutter dengan Firebase sebagai backend, menyediakan pengalaman yang seamless untuk mengelola keuangan harian.

### ✨ Fitur Utama

- **Autentikasi Pengguna**
  - Login & Register dengan email/password
  - Forgot Password (Reset via email)
  - Session management yang aman

- **Manajemen Transaksi (CRUD)**
  - Tambah transaksi (pemasukan/pengeluaran)
  - Edit transaksi
  - Hapus transaksi
  - Lihat riwayat transaksi

- **Kategorisasi**
  - Kategori pemasukan: Gaji, Bonus, Investasi, Freelance, Bisnis, Hadiah, dll
  - Kategori pengeluaran: Makan, Transport, Belanja, Tagihan, Kesehatan, Hiburan, dll
  - Icon emoji untuk setiap kategori

- **Metode Pembayaran**
  - Tunai
  - Transfer Bank
  - E-Wallet
  - Kartu Kredit
  - QRIS

- **Dashboard & Statistik**
  - Saldo total real-time
  - Total pemasukan & pengeluaran
  - Transaksi terbaru
  - Filter berdasarkan kategori, metode pembayaran, tanggal
  - Sorting (terbaru, terlama, terbesar, terkecil)

- **Filter Lanjutan**
  - Filter by kategori
  - Filter by metode pembayaran
  - Filter by tanggal (bulan, range tanggal)
  - Multiple filter kombinasi

- **User Experience**
  - Dark mode / Light mode
  - User identification (nama user di dashboard)
  - Responsive UI dengan Material Design 3
  - Pull-to-refresh untuk update data
  - Loading states & error handling

- **Desain Modern**
  - Gradient cards
  - Smooth animations
  - Icon-based categorization
  - Color-coded transactions (hijau untuk income, merah untuk expense)

## 👥 Tim Pengembang

Aplikasi ini dikembangkan oleh mahasiswa Universitas Sebelas Maret sebagai proyek Praktikum Pemrograman Berbasis Platform (PPB):

1. **Azzam Tsabitul Jamil** - K3523001
2. **Conan Zulkarnain** - K3523023  
3. **Muhammad Fahry Ali** - K3523047
4. **Rosyid Hanafitri Utomo** - K3523069

## 🛠️ Teknologi yang Digunakan

### Frontend
- **Flutter** 3.x - Cross-platform UI framework
- **Dart** - Programming language
- **Provider** - State management
- **Material Design 3** - UI components

### Backend & Services
- **Firebase Authentication** - User authentication
- **Cloud Firestore** - NoSQL database
- **Firebase Core** - Firebase SDK

### Libraries & Packages
- `firebase_core: ^3.15.2` - Firebase initialization
- `firebase_auth: ^5.7.0` - Authentication
- `cloud_firestore: ^5.6.12` - Database
- `provider: ^6.1.1` - State management
- `intl: ^0.20.2` - Internationalization & date formatting
- `google_fonts: ^6.1.0` - Custom fonts

## 📂 Struktur Project

```
lib/
├── main.dart                          # Entry point aplikasi
├── models/
│   ├── transaction_model.dart         # Model data transaksi
│   └── user_model.dart                # Model data user
├── providers/
│   ├── transaction_provider.dart      # State management transaksi
│   └── theme_provider.dart            # State management tema
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart          # Halaman login
│   │   ├── register_screen.dart       # Halaman register
│   │   └── forgot_password_screen.dart # Halaman reset password
│   ├── home/
│   │   └── home_screen.dart           # Dashboard utama
│   └── transaction/
│       ├── add_transaction_screen.dart    # Tambah transaksi
│       ├── edit_transaction_screen.dart   # Edit transaksi
│       └── transaction_list_screen.dart   # Daftar transaksi
├── services/
│   ├── auth_service.dart              # Service autentikasi
│   └── database_service.dart          # Service database
├── utils/
│   └── constants.dart                 # Konstanta (kategori, metode pembayaran)
└── widget/                            # Custom widgets (jika ada)

android/
├── app/
│   ├── build.gradle.kts               # Gradle build configuration
│   ├── proguard-rules.pro             # ProGuard rules untuk minifikasi
│   └── google-services.json           # Firebase config
└── ...

ios/                                   # iOS configuration
web/                                   # Web configuration
```

## 🚀 Cara Instalasi & Menjalankan

### Prerequisites

Pastikan sudah terinstall:
- Flutter SDK (3.x atau lebih baru)
- Dart SDK
- Android Studio / VS Code
- Git
- Firebase CLI (opsional)

### Langkah Instalasi

1. **Clone repository**
```bash
git clone https://github.com/theateew/mywallet2.git
cd mywallet2
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Setup Firebase**
   - Buat project baru di [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Email/Password)
   - Enable Cloud Firestore
   - Download `google-services.json` dan letakkan di `android/app/`
   - Download `GoogleService-Info.plist` dan letakkan di `ios/Runner/`

4. **Run aplikasi**
```bash
# Mode debug
flutter run

# Mode release
flutter run --release
```

## 📦 Build untuk Production

### Build APK (Android)

**APK Universal (satu file untuk semua device)**
```bash
flutter build apk --release --tree-shake-icons
```

**APK Split per ABI (ukuran lebih kecil, rekomendasi)**
```bash
flutter build apk --release --split-per-abi --tree-shake-icons --split-debug-info=build/symbols
```

Output files:
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk` (untuk HP modern, ~18MB)
- `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk` (untuk HP lama, ~16MB)
- `build/app/outputs/flutter-apk/app-x86_64-release.apk` (untuk emulator, ~20MB)

### Build App Bundle (untuk Play Store)
```bash
flutter build appbundle --release --tree-shake-icons --split-debug-info=build/symbols
```

Output: `build/app/outputs/bundle/release/app-release.aab`

## 🔄 Workflow Aplikasi

### 1. Authentication Flow
```
Start → Login Screen
         ├─ Register → Create Account → Dashboard
         ├─ Login → Verify Credentials → Dashboard
         └─ Forgot Password → Send Reset Email → Email → Reset Password
```

### 2. Main App Flow
```
Dashboard (Home Screen)
├─ Summary Card (Saldo Total, Pemasukan, Pengeluaran)
├─ Filter Controls (Kategori, Urutan, Metode, Tanggal)
├─ Transaksi Terbaru (List 5 teratas)
│   ├─ Tap Item → Detail Transaksi
│   └─ Long Press → Edit/Delete
├─ FloatingActionButton → Add Transaction
└─ Navigation
    ├─ Dark/Light Mode Toggle
    └─ Logout
```

### 3. Transaction CRUD Flow
```
Add Transaction
├─ Pilih Tipe (Pemasukan/Pengeluaran)
├─ Pilih Kategori (dengan icon emoji)
├─ Input Nominal
├─ Pilih Metode Pembayaran
├─ Pilih Tanggal
├─ Input Deskripsi
└─ Save → Update Provider → Sync to Firestore

Edit Transaction
├─ Load Data Existing
├─ Edit Fields
└─ Save → Update Provider → Sync to Firestore

Delete Transaction
├─ Confirmation Dialog
└─ Confirm → Delete from Provider → Remove from Firestore
```

### 4. Filter & Sort Flow
```
Home Screen Filters
├─ Kategori Dropdown → Filter by selected category
├─ Urutkan Dropdown → Sort (Terbaru/Terlama/Terbesar/Terkecil)
├─ Metode Dropdown → Filter by payment method
└─ Tanggal Button → Dialog
    ├─ Pilih Bulan → Filter by month/year
    ├─ Pilih Range → Filter by date range
    └─ Reset Filter → Clear all date filters
```

## 🗄️ Struktur Database (Firestore)

### Collection: `users`
```javascript
{
  uid: string,
  name: string,
  email: string,
  createdAt: timestamp
}
```

### Collection: `transactions`
```javascript
{
  id: string,
  userId: string,
  type: "income" | "expense",
  amount: number,
  category: string,
  categoryIcon: string (emoji),
  description: string,
  paymentMethod: string,
  date: timestamp,
  createdAt: timestamp
}
```

## 🎨 Design Patterns & Architecture

- **State Management**: Provider pattern untuk reactive state
- **Service Layer**: Separation of concerns (AuthService, DatabaseService)
- **Model-View-Provider**: Clean architecture
- **Singleton Services**: Single instance untuk Firebase services
- **Stream-based Updates**: Real-time data sync dengan Firestore streams

## 🔐 Keamanan

- Autentikasi menggunakan Firebase Authentication
- Data user terpisah berdasarkan userId
- Firestore Security Rules (perlu dikonfigurasi)
- ProGuard/R8 code obfuscation untuk production build
- Environment-based configuration

## 🐛 Known Issues & Future Improvements

### Planned Features
- [ ] Export data ke CSV/Excel
- [ ] Chart/grafik statistik
- [ ] Budget planning & alerts
- [ ] Multi-currency support
- [ ] Recurring transactions
- [ ] Receipt/bill photo upload
- [ ] Backup & restore
- [ ] Biometric authentication

## 📝 License

This project is developed for educational purposes as part of Praktikum Pemrograman Berbasis Platform at Universitas Sebelas Maret.

## 📧 Contact

Untuk pertanyaan atau saran, silakan hubungi tim pengembang melalui GitHub Issues atau email.

---

**Universitas Sebelas Maret**  
Praktikum Pemrograman Berbasis Platform  
© 2025 MyWallet Team
