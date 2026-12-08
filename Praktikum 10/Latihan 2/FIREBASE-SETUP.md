# Firebase — wajib dijalankan di laptopmu (Checkpoint 2, B.1–B.3)

`lib/main.dart` di project ini mengimpor `package:resepku/firebase_options.dart`.
File itu TIDAK ada di zip ini karena dibuat oleh `flutterfire configure` di
komputermu, untuk project Firebase-mu sendiri. Tanpa file itu project tidak
bisa di-build — itu normal, bukan error kode.

1. Buka console.firebase.google.com, buat project `resepku-2411533016`,
   aktifkan Authentication > Sign-in method > Email/Password.
2. Di terminal (sekali per komputer):
   `npm install -g firebase-tools` lalu `firebase login`
   lalu `dart pub global activate flutterfire_cli`
3. Di folder project ini: `flutterfire configure` — pilih project tadi,
   pilih platform android. Perintah ini membuat `lib/firebase_options.dart`
   dan `android/app/google-services.json`.
4. `flutter pub add firebase_core firebase_auth` (sudah ada di pubspec.yaml,
   jalankan `flutter pub get`), lalu Stop dan Run ulang.

Panduan lengkap langkah demi langkah ada di `../PANDUAN-SETUP-POIN-4.md`
di folder induk `modul 10`. File hasil `flutterfire configure` di folder
Checkpoint 2 bisa disalin ke folder ini, tidak usah configure ulang.
