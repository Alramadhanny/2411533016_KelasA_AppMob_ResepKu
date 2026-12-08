# Jawaban Pertanyaan Analisis — Modul Praktikum 10

Masing-masing cukup satu paragraf pendek, sesuai permintaan modul.

## 1. Mengapa tag Hero memakai id resep, dan apa yang terjadi jika semua foto memakai tag yang sama?

Tag Hero harus unik untuk setiap resep karena Hero bekerja dengan mencocokkan tag yang sama di halaman asal dan halaman tujuan saat terjadi perpindahan halaman. Dengan tag `recipe-image-<id>`, foto resep yang diketiklah yang "terbang" ke foto resep yang sama di halaman detail, sementara foto resep lain tidak ikut bergerak. Jika semua foto memakai tag yang sama, Flutter tidak tahu foto mana yang harus diterbangkan ke mana, sehingga animasi menjadi kacau atau salah sasaran: foto yang diketik bisa "terbang" ke foto resep lain, muncul error karena ada beberapa Hero dengan tag yang sama dalam satu halaman, atau animasi sama sekali tidak berjalan sebagaimana mestinya.

## 2. AuthGate menyimpan Stream di initState. Hubungkan alasannya dengan aturan Future pada FutureBuilder di Pertemuan 11.

Aturannya sama seperti pada FutureBuilder di Pertemuan 11: Future (atau Stream) tidak boleh dibuat di dalam `build`, karena `build` bisa dipanggil berulang kali setiap kali widget di-build ulang, dan setiap pemanggilan akan membuat Future atau Stream yang baru. Pada AuthGate, jika `authStateChanges()` dipanggil di dalam `build`, setiap build ulang akan membuat stream baru dan status login yang sedang didengarkan bisa terputus atau diulang dari awal, sehingga halaman bisa berkedip atau kembali ke halaman Masuk. Karena itu stream dibuat sekali saja di `initState` dan disimpan di field `_authStream`, lalu StreamBuilder hanya memakai stream yang sama itu setiap kali build, persis seperti Future yang dibuat sekali di `initState` lalu dipakai berulang oleh FutureBuilder.

## 3. Firebase mengembalikan invalid-credential, baik ketika email tidak terdaftar maupun ketika password salah. Mengapa perilaku ini lebih aman?

Perilaku ini lebih aman karena tidak membocorkan informasi kepada pihak yang mencoba menebak akun. Jika Firebase membedakan pesannya, misalnya "email tidak terdaftar" untuk email yang salah dan "password salah" untuk password yang salah, penyerang bisa mencoba banyak alamat email satu per satu dan dari pesannya tahu email mana saja yang memang terdaftar di aplikasi, lalu memusatkan serangan menebak password hanya pada akun-akun yang sudah diketahui ada. Dengan satu pesan yang sama, "Email atau password salah.", untuk kedua kasus tersebut, penyerang tidak mendapat petunjuk apakah emailnya yang salah atau passwordnya yang salah, sehingga upaya enumerasi akun menjadi jauh lebih sulit.

## 4. Mengapa aplikasi berjalan normal saat flutter run, tetapi APK rilis tanpa izin INTERNET tidak dapat memuat data?

Karena mode debug dan mode rilis memakai manifest yang berbeda: saat `flutter run`, Flutter memakai manifest debug yang secara otomatis sudah menyertakan izin INTERNET, sehingga aplikasi bisa mengakses internet tanpa kita menulis apa pun. Build rilis hanya memakai manifest utama (`android/app/src/main/AndroidManifest.xml`), dan izin INTERNET tidak ditambahkan secara otomatis di sana. Jadi tanpa baris `<uses-permission android:name="android.permission.INTERNET"/>` di manifest utama, APK rilis sama sekali tidak diizinkan sistem Android untuk mengakses jaringan, sehingga request ke dummyjson.com maupun ke Firebase selalu gagal dan daftar resep menampilkan error, walaupun kodenya persis sama dengan yang berjalan normal di emulator.

## 5. Favorit masih disimpan di SQLite milik HP. Apa akibatnya jika dua akun bergantian login di HP yang sama, dan bagaimana Cloud Firestore dapat mengatasinya?

Karena favorit disimpan di SQLite yang melekat pada HP, bukan pada akun, maka favorit itu milik perangkat, bukan milik pengguna: jika dua akun bergantian login di HP yang sama, akun kedua akan melihat favorit akun pertama, dan perubahan yang dibuat akun kedua akan menimpa atau tercampur dengan favorit akun pertama, sehingga privasi dan data masing-masing akun tidak terjaga. Cloud Firestore mengatasinya dengan menyimpan favorit di cloud berdasarkan identitas akun, yaitu di path `users/{uid}/favorites/{recipeId}` dengan `uid` dari Firebase Authentication, sehingga setiap akun punya koleksi favoritnya sendiri yang mengikuti akun ke HP mana pun; ditambah Security Rules yang hanya mengizinkan setiap user membaca dan menulis datanya sendiri, favorit dua akun di HP yang sama pun tetap terpisah.
