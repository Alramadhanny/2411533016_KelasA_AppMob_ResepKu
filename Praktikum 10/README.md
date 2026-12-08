# ResepKu — Modul Praktikum 10: Animasi, Firebase Authentication, dan APK Rilis

Praktikum Aplikasi Mobile (DIF61145) — Departemen Informatika, FTI Universitas Andalas
Dosen pengampu: Arifan Rahman, M.Kom. — Alokasi waktu: 120 menit — Penilaian: laporan praktikum individu.

## Yang ada di zip ini — 7 project lengkap, bukan file patch

Zip ini dibuat dari project Modul 9-mu yang kamu kirim lewat Google Drive
(`Praktikum9.zip`, folder `ResepKu_L3` — tahap paling akhir Modul 9:
pengaturan + favorit SQLite v3 + urutan favorit + hapus semua + hitungan
"Sudah dimasak"). Itu titik awal Modul 10.

Identitas sudah diganti di semua folder, di `lib/widgets/identity_footer.dart`:
`2411533003 • Jiyad Rifqi Pasaribu` menjadi
`2411533016 • Abdullah Al Ramadhani`.
Nama package juga diseragamkan menjadi `resepku` di semua folder
(sebelumnya tiap folder Modul 9 bernama `resepku_c1`, `resepku_c2`, dst),
supaya sesuai dengan kode di PDF Modul 10 (`package:resepku/...`).

| Folder di zip ini | Isi |
|---|---|
| `Checkpoint 1/` | Bagian A — Hero + AnimatedSwitcher (foto "terbang", hati beranimasi) |
| `Checkpoint 2/` | Bagian B — Login Firebase Authentication (AuthService, AuthGate, LoginPage) |
| `Checkpoint 3/` | Bagian C — Ikon, izin INTERNET, signing keystore, APK rilis 1.0.0+10 |
| `Bagian D/` | Bagian D — Pengujian: FakeAuthService + auth_service_test + 2 test widget login |
| `Latihan 1/` | Wajib: Lupa password (email reset + SnackBar) |
| `Latihan 2/` | Wajib: Ketuk dua kali foto di DetailPage untuk favorit + hati meletup |
| `Latihan 3/` | Bonus: Favorit per akun dengan Cloud Firestore |

`ANALISIS.md` berisi jawaban 5 pertanyaan analisis modul.
`PANDUAN-SETUP-POIN-4.md` berisi langkah setup Firebase, ikon, dan signing
langkah demi langkah, mulai dari sini kalau baru pertama kali setup.

## Cara pakai — konsep salin folder checkpoint

Setiap folder di atas adalah **project Flutter lengkap** yang bisa langsung
dibuka di VS Code dan di-run. Buka foldernya langsung, bukan folder
`modul 10/`-nya.

1. Kerjakan `Checkpoint 1/` sampai beres: buka folder itu di VS Code,
   `flutter pub get`, jalankan di HP/emulator, uji animasi, screenshot
   Checkpoint 1. Folder itu sudah selesai di tahap itu — jangan ubah lagi.
2. Mau lanjut ke Checkpoint 2? **Copy seluruh folder `Checkpoint 1`
   menjadi `Checkpoint 2` di laptopmu** — atau langsung pakai folder
   `Checkpoint 2/` dari zip ini, karena isinya memang sudah hasil salinan
   itu ditambah Bagian B. Jangan mengedit folder `Checkpoint 1` lagi.
3. Begitu seterusnya berantai:
   `Checkpoint 1` → copy → + Bagian B = `Checkpoint 2` →
   copy → + Bagian C = `Checkpoint 3` → copy → + Bagian D →
   copy → + Latihan 1 → copy → + Latihan 2 → copy → + Latihan 3.
4. Di akhir ada 7 folder project lengkap, masing-masing beku di tahapnya.
   Kalau `Checkpoint 2` rusak, `Checkpoint 1` tetap aman dan masih bisa
   dibuka untuk screenshot laporan.

## Yang wajib kamu lakukan sendiri di laptopmu

Kode di zip ini belum dikompilasi di sini karena Flutter tidak terpasang
di sini. Jalankan `flutter analyze` dan `flutter test` di laptopmu
di tiap folder sebelum lanjut.

**Checkpoint 2 — Firebase (ini maksud pertanyaan 4 kemarin).**
`lib/main.dart` di `Checkpoint 2` dan seterusnya mengimpor
`package:resepku/firebase_options.dart`. File itu tidak ada di zip ini,
karena file itu dibuat oleh `flutterfire configure` di komputermu, untuk
project Firebase-mu sendiri — saya tidak bisa membuatnya dari sini.
Tanpa file itu project tidak bisa di-build, dan itu normal, bukan error
kode. Langkahnya ada di `Checkpoint 2/FIREBASE-SETUP.md`:
buat project `resepku-2411533016` di console.firebase.google.com,
aktifkan Authentication > Email/Password, lalu jalankan
`flutterfire configure` di folder project itu. Perintah itu membuat
`lib/firebase_options.dart` dan `android/app/google-services.json`.
Jalankan juga `flutter pub get` setelah itu, lalu Stop dan Run ulang.

**Checkpoint 3 — ikon dan signing.**
- Ikon: sumber ikon ada di `assets/icon/icon.png` dan
  `assets/icon/icon_foreground.png` (diambil dari `assets/images/logo.png`
  yang sudah ada di project). Jalankan `dart run flutter_launcher_icons`
  untuk membuat ikon launcher semua ukuran. Sampai perintah itu dijalankan,
  `android:icon="@mipmap/launcher_icon"` di manifest belum punya file ikonnya.
- Signing: buat keystore dengan `keytool` (Langkah C.4), lalu isi
  `android/key.properties` dari `android/key.properties.TEMPLATE`.
  Jangan commit `key.properties` dan jangan sertakan file `.jks` di laporan
  atau repository. Kalau `key.properties` tidak ada, build rilis akan gagal
  di signing — itu tanda file itu belum dibuat.
- Versi sudah diubah menjadi `1.0.0+10` di `pubspec.yaml`.

**Bagian D — test.**
`test/widget_test.dart` di `Bagian D` dan seterusnya sudah diperbaiki
untuk Modul 10, termasuk 2 test login baru. Satu penyesuaian penting:
`test/fixtures.dart` sekarang berisi **3 resep**, jadi test
login berhasil memakai `findsNWidgets(3)` seperti contoh di modul.

**Latihan 3 — Firestore.**
`main.dart` sudah memakai `FirestoreFavoriteStore()` dan `AuthGate`
memuat ulang favorit setiap kali akun yang login berganti, supaya favorit
akun A tidak terlihat oleh akun B. Langkahnya ada di
`Latihan 3/LATIHAN-3.md`, termasuk isi `firestore.rules` yang harus
di-publish di Firebase Console. Tambahkan `cloud_firestore` dengan
`flutter pub get`, lalu Stop dan Run ulang.

## Aturan penting

- Aktifkan Email/Password di Firebase Console dulu. Kalau belum, login
  dan daftar selalu gagal dengan kode `operation-not-allowed`.
- Stop lalu Run ulang setiap habis pasang plugin baru
  (`firebase_core`, `firebase_auth`, `cloud_firestore`). Hot reload
  tidak cukup.
- Izin INTERNET sudah ada di `AndroidManifest.xml` utama di
  `Checkpoint 3` dan seterusnya. Tanpa baris itu, APK rilis selalu
  menampilkan "Tidak ada koneksi internet" walaupun di emulator normal.
- Jalankan di emulator Android atau HP Android, bukan Chrome —
  `sqflite` dan build APK tidak berjalan di Chrome.
- Jangan uninstall aplikasi di tengah jalan kalau tidak diminta.

## Checkpoint — screenshot untuk laporan

| Checkpoint | Isi screenshot |
|---|---|
| Checkpoint 1 | Hero sedang "terbang" (pakai `timeDilation`) + halaman detail |
| Checkpoint 2 | Halaman Masuk dengan pesan error password salah; Pengaturan yang menampilkan email; Firebase Console → Authentication → Users yang menampilkan akunmu |
| Checkpoint 3 | Launcher HP/emulator yang menampilkan ikon ResepKu + HomePage dari APK rilis |

## Laporan (rubrik modul)

Screenshot Checkpoint 1–3, output `flutter analyze` dan `flutter test`,
tabel uji Langkah D.4, jawaban pertanyaan analisis, serta kode dan
screenshot Latihan 1 dan 2 (dan Latihan 3 bila dikerjakan).
**Setiap screenshot aplikasi wajib memperlihatkan footer NIM dan nama
(Modul 6).** Screenshot tanpa footer atau dengan identitas orang lain
tidak dinilai. Screenshot Firebase Console tidak memerlukan footer.

| Komponen | Bobot | Kriteria lulus |
|---|---|---|
| Checkpoint 1 (Hero dan AnimatedSwitcher) | 10% | Foto beranimasi di list dan grid |
| Checkpoint 2 (login Firebase) | 20% | Daftar, masuk, keluar, dan pesan error berjalan |
| Checkpoint 3 (APK rilis) | 20% | APK terpasang dengan ikon, nama, dan data termuat |
| Output `flutter analyze` dan `flutter test` | 5% | Tanpa error; semua test lulus |
| Tabel uji Langkah D.4 | 5% | Ketujuh skenario sesuai |
| Pertanyaan analisis | 10% | Kelimanya dijawab dengan alasan |
| Latihan 1 — lupa password | 15% | Email reset terkirim; SnackBar tampil |
| Latihan 2 — ketuk dua kali | 15% | Favorit bertambah dan animasi berjalan |
| Latihan 3 (bonus) | +5% | Favorit berbeda untuk setiap akun |

Sebelum pulang: `git commit -m "Modul 10"` atau salin folder project ke
tempat aman. File APK rilis (`app-arm64-v8a-release.apk` atau
`app-x86_64-release.apk` bila memakai emulator) diunggah ke iLearn.

## Perbedaan dengan zip Modul 10 sebelumnya

Zip Modul 10 yang dikirim sebelumnya hanya berisi file yang berubah di
tiap tahap (pola patch seperti zip Modul 9). Zip ini menggantikannya:
tiap folder sudah berisi project lengkap hasil rantai salinan di atas,
dibangun dari project Modul 9-mu sendiri, bukan dari contoh generik.
