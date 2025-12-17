= Pendahuluan

== Latar Belakang

Kalau kita lihat perkembangan teknologi sekarang ini, kemampuan berbagai sistem untuk saling terhubung dan berkomunikasi itu jadi hal yang cukup krusial, terutama dalam pengembangan aplikasi. Coba bayangkan kasusnya begini: ada tiga toko online yang masing-masing punya cara berbeda dalam menyimpan data produknya. Pasti repot kalau mau ngegabungin datanya, kan? Nah, dari masalah itulah kami bikin proyek ini, yaitu sistem yang bisa menghubungkan ketiga vendor dengan format data yang berbeda-beda supaya jadi satu sistem yang terintegrasi dengan baik.

Proyek Sistem Integrasi Multi-Vendor API ini kami kerjakan sebagai tugas Ujian Akhir Semester mata kuliah Interoperabilitas. Intinya, kami coba mengintegrasikan data produk dari tiga vendor (Vendor A, Vendor B, dan Vendor C) yang struktur datanya beda-beda menjadi satu format standar lewat API Integrator.

== Deskripsi Sistem

Sistem yang kami bangun ini terdiri dari empat komponen utama, yaitu:

*Vendor A (Produk Sembako):* Vendor ini menyediakan data produk dengan format yang cenderung tradisional, menggunakan field seperti `kd_produk`, `nm_brg`, `hrg`, dan `ket_stok`. Fokus produknya adalah sembako kayak kopi bubuk, kerupuk, susu, gula, sama telur. Untuk penamaan fieldnya sendiri menggunakan bahasa Indonesia yang memang umum dipakai di sistem-sistem lokal.

*Vendor B (Produk Fashion):* Beda sama Vendor A, Vendor B ini pakai format yang lebih modern dengan field `sku`, `productName`, `price`, dan `isAvailable`. Produk yang dijual adalah fashion lokal Banyuwangi seperti kaos, tas, dan jaket. Format datanya mengikuti konvensi internasional yang lebih standar.

*Vendor C (Produk Kuliner):* Nah, kalau Vendor C ini struktur datanya paling kompleks karena pakai object nested dengan `details` dan `pricing`. Vendor C ini menyediakan menu makanan dan minuman khas Banyuwangi seperti Nasi Tempong, Sate Ayam, Es Teh, sama Jus Jambu.

*API Integrator:* Ini bisa dibilang jantungnya sistem kami. Tugasnya adalah mengambil data dari ketiga vendor tadi, terus mengubah formatnya supaya seragam, dan menyajikannya dalam format standar yang konsisten. Jadi dengan begitu, client cuma perlu akses satu endpoint aja untuk dapetin data dari semua vendor.

== Tujuan Proyek

Adapun tujuan dari pengembangan sistem ini antara lain:

- Menerapkan konsep interoperabilitas dalam integrasi multi-vendor API
- Membuktikan bahwa data dari berbagai format yang berbeda bisa diubah menjadi format standar yang unified
- Membuat sistem yang scalable dengan arsitektur yang jelas supaya bisa dikembangkan lebih lanjut
- Menerapkan best practices dalam pengembangan REST API menggunakan Node.js dan Express
- Belajar cara menangani error dan validasi data dengan baik

== Pembagian Tugas Tim

Untuk pembagian tugas dalam kelompok kami adalah sebagai berikut:

*Dian Restu Khoirunnisa (Vendor A Developer):* Bertanggung jawab mengembangkan API Vendor A yang menyediakan data produk sembako. Mengimplementasikan endpoint dengan format data khas Vendor A dan melakukan deployment ke Vercel.

*Danish Naisyila Azka (Vendor B Developer):* Bertugas mengembangkan API Vendor B untuk produk fashion lokal. Menggunakan syntax ES6 modern dengan struktur data yang ada field `sku` dan `isAvailable`.

*Nadhifah Afiyah Qurota'ain (Vendor C Developer):* Membangun API Vendor C untuk produk kuliner yang punya struktur data nested. Mengimplementasikan kategori produk (Food/Drink) sama sistem pricing yang terpisah (base_price + tax).

*Vina Faizatus Sofita (Integrator Developer):* Mengembangkan sistem integrator yang jadi inti dari proyek ini. Bertanggung jawab untuk mengambil data dari ketiga vendor, melakukan transformasi data, normalisasi format, dan menyajikan unified API. Selain itu juga bikin health check dan error handling.

== Teknologi yang Digunakan

Berikut adalah teknologi dan tools yang kami pakai dalam pengembangan sistem ini:

- *Node.js & Express.js:* Framework utama untuk membangun REST API
- *JavaScript (ES6):* Bahasa pemrograman yang digunakan
- *CORS:* Untuk menangani Cross-Origin Resource Sharing
- *Vercel:* Platform deployment untuk semua vendor API
- *Git:* Version control untuk kolaborasi tim
- *Postman/Thunder Client:* Tools untuk testing API endpoint