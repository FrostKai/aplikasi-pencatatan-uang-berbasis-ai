# Noma

Noma adalah aplikasi pencatatan keuangan pribadi untuk Android. Fokusnya sederhana: mencatat pemasukan, pengeluaran, struk belanja, dan melihat laporan keuangan tanpa perlu backend atau akun online.

Data utama aplikasi disimpan secara lokal di perangkat menggunakan SQLite, sehingga transaksi, histori, dashboard, dan laporan tetap bisa dibuka secara offline.

## Fitur Utama

- Dashboard ringkas untuk melihat saldo, pemasukan, pengeluaran, dan transaksi terbaru.
- Pencatatan transaksi manual.
- Input transaksi dari teks AI.
- Scan struk dengan AI untuk mendeteksi merchant, total, tanggal, kategori, dan item belanja.
- Histori transaksi per bulan dengan filter, pencarian, dan pagination.
- Laporan keuangan berisi ringkasan, kategori, merchant, grafik, dan insight item struk.
- CRUD kategori.
- Backup dan restore data transaksi.
- Export laporan ke PDF/Excel.
- Product tour, dark mode, dan tampilan glassmorphism.

## Download APK

Buka halaman **Releases** di GitHub:

https://github.com/FrostKai/noma-apps/releases

Pilih file APK sesuai HP:

| File | Untuk |
| --- | --- |
| `noma-arm64.apk` | Sebagian besar HP Android modern. Pilihan pertama yang disarankan. |
| `noma-arm32.apk` | HP Android lama atau 32-bit. |
| `noma-universal.apk` | Fallback jika tidak tahu tipe CPU HP, ukurannya lebih besar. |

Minimum Android yang didukung: **Android 7.0 / API 24**.

Jika Android menolak instalasi, pastikan:

1. File APK terunduh penuh, bukan file rusak dari chat.
2. Izin **Install unknown apps** aktif untuk browser/file manager yang digunakan.
3. APK yang dipilih sesuai arsitektur HP.
4. Jika sebelumnya menginstal versi lama dengan package berbeda, backup data dulu sebelum mencopot aplikasi lama.

## Panduan Singkat

1. Install APK.
2. Buka Noma.
3. Tambah transaksi secara manual, lewat AI teks, atau scan struk.
4. Buka tab Transaksi untuk melihat histori bulanan.
5. Buka Laporan untuk melihat statistik keuangan.
6. Gunakan Backup di Pengaturan sebelum mengganti HP atau menghapus aplikasi.

## Offline dan Privasi

Noma bersifat offline-first. Data transaksi, kategori, laporan, histori, dan item struk disimpan di database lokal perangkat.

Fitur yang membutuhkan internet hanya fitur AI seperti parsing teks/struk jika API key digunakan. API key disimpan di perangkat pengguna dan tidak ada backend server Noma.

## Tech Stack

- Flutter
- Dart
- Riverpod
- Drift
- SQLite
- Gemini API untuk fitur AI
- Android native release build dengan R8/resource shrinking

## Build Android

```powershell
cd noma
flutter pub get
flutter analyze
flutter test
flutter build apk --release --split-per-abi --target-platform android-arm,android-arm64
flutter build apk --release --target-platform android-arm,android-arm64
```

APK hasil build berada di:

```text
noma/build/app/outputs/flutter-apk/
```

File release yang dibagikan:

```text
noma-arm64.apk
noma-arm32.apk
noma-universal.apk
SHA256SUMS.txt
```

## Catatan Release

Versi saat ini: `1.1.2`

### v1.1.2 - AI & Reminder Fix

- AI Teks memakai model Gemini aktif.
- AI Teks tetap bisa fallback ke parser lokal saat API key belum tersedia atau layanan AI tidak dapat dihubungi.
- Nomi AI mengirim riwayat chat dalam urutan percakapan yang benar.
- API key Gemini invalid tetap menampilkan error jelas.
- Pengingat catatan harian Android diperbaiki agar bisa dimatikan lalu diaktifkan ulang.

Package Android: `com.noma.app`

APK ditandatangani dengan release keystore lokal. Jangan commit atau membagikan file keystore dan `android/key.properties`.
