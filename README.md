# Toko Farhan

Aplikasi toko bahan makanan sederhana untuk praktikum Software Testing.

## Fitur Utama

- **Sistem Login & Register** dengan role User dan Admin
- **User Role**: Pembeli yang dapat melihat katalog dan membeli barang
- **Admin Role**: Pengelola yang dapat mengelola user dan sistem
- **Katalog Barang**: Daftar barang dengan kategori, harga, dan pencarian
- **Keranjang Belanja**: Tambah/kurangi item dan lihat total
- **Struk Belanja**: Struk otomatis setelah checkout
- **Dashboard Admin**: Kelola user, tambah/hapus user, ubah role

## Akun Demo

**Admin:**
- Email: `admin@tokofarhan.com`
- Password: `admin123`

**User:**
- Email: `user@tokofarhan.com`
- Password: `user123`

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Cara Menjalankan Test

```bash
flutter test              # semua unit test
flutter test test/auth_test.dart  # test authentication
flutter test integration_test/    # integration test
```

## Struktur Proyek

```
lib/
├── models/
│   ├── barang.dart
│   ├── item_belanja.dart
│   ├── transaksi.dart
│   └── user.dart              # Model User dengan role
├── services/
│   ├── toko_service.dart
│   ├── keranjang_service.dart
│   ├── struk_service.dart
│   └── auth_service.dart      # Service autentikasi & manajemen user
├── providers/
│   ├── keranjang_provider.dart
│   └── auth_provider.dart     # Provider state management auth
├── screens/
│   ├── login_screen.dart      # Screen login
│   ├── register_screen.dart   # Screen registrasi
│   ├── home_screen.dart       # Home untuk user
│   ├── keranjang_screen.dart  # Keranjang belanja
│   ├── struk_screen.dart      # Struk belanja
│   └── admin_screen.dart      # Dashboard admin
├── constants.dart             # Konstanta warna & toko
└── main.dart                  # Entry point & routing

test/
├── barang_test.dart
├── transaksi_test.dart
├── auth_test.dart             # Test authentication
└── widget_test.dart

integration_test/
└── toko_integration_test.dart

.github/workflows/
└── ci.yml                     # GitHub Actions CI/CD
```

## Fitur Keamanan

- Login dengan email dan password
- Role-based access control (RBAC)
- Admin dapat mengelola user
- User terpisah dari admin dalam mengakses fitur

## Teknologi

- **Framework**: Flutter 3.22+
- **State Management**: Provider
- **Database**: In-memory (untuk demo)
- **Testing**: Flutter Test + Integration Test
