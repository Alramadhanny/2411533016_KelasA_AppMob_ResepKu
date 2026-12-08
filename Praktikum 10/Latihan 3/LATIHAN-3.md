# Latihan 3 (bonus) — Favorit per akun dengan Cloud Firestore

1. Di Firebase Console, buat database Firestore (mode production).
2. `flutter pub add cloud_firestore` (sudah ada di pubspec.yaml — jalankan `flutter pub get`), lalu Stop dan Run ulang.
3. Salin isi `firestore.rules` ke Firebase Console > Firestore > Rules, lalu Publish.
4. `main.dart` sudah memakai `FirestoreFavoriteStore()` (bukan SQLite).
   `AuthGate` memuat ulang favorit setiap kali akun yang login berganti.
5. Uji dengan dua akun di HP yang sama: login akun A, simpan 1 favorit,
   logout, login akun B — favorit akun A tidak boleh terlihat.

Catatan: kalau belum login, `getAll()` mengembalikan daftar kosong
(aman, tidak crash). Setelah login, favorit akun itu dimuat ulang.
