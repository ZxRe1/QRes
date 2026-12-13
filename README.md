# QRess

Eksperimen aplikasi Android Flutter untuk membuat dan memindai QR Code.

## Fitur prototipe
- Membuat QR dari teks atau URL.
- Memindai QR menggunakan kamera.
- Riwayat lokal (maksimal 100 aktivitas).
- Tema sistem, terang, dan gelap.
- Tidak membutuhkan akun atau server.

## Build APK
Repositori ini menggunakan GitHub Actions. Unggah seluruh isi ZIP ke root repositori GitHub, lalu buka tab **Actions** dan jalankan workflow **Build QRess APK**. Hasil APK tersedia pada bagian Artifacts setelah workflow berhasil.

Workflow membuat folder Android dengan `flutter create`, menetapkan minimum Android API 26 (Android 8), menjalankan tes, lalu membangun APK release.

## Catatan
Ini adalah prototipe eksperimen. Fitur ekspor/simpan QR sebagai gambar ke galeri belum termasuk dalam build awal. Pemindaian memerlukan izin kamera saat aplikasi berjalan.
