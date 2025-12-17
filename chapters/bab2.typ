= Implementasi Vendor A (Produk Sembako)

== Deskripsi Vendor A

Vendor A ini dikembangkan oleh Dian Restu Khoirunnisa dan berfungsi untuk menyediakan API produk sembako. API yang dibikin ini pakai struktur data yang cukup sederhana dengan penamaan field menggunakan bahasa Indonesia, mirip kayak sistem-sistem tradisional yang biasa kita temui di toko-toko lokal.

== Struktur Data Vendor A

Format data yang dipakai Vendor A ini cukup straightforward dan gampang dipahami:

- *kd_produk:* Kode produk dengan format "A001", "A002", dan seterusnya
- *nm_brg:* Nama barang atau produk
- *hrg:* Harga produk dalam format string (contohnya "15000")
- *ket_stok:* Keterangan stok dengan nilai "ada" atau "habis"

Struktur seperti ini dipilih karena memang simpel dan mudah dipahami, apalagi untuk sistem yang masih pakai konvensi penamaan lokal.

== Implementasi Kode

Berikut adalah implementasi lengkap dari API Vendor A:

```javascript
const express = require('express');
const cors = require('cors');

const app = express();
app.use(cors());

const vendorAData = [
  {
    kd_produk: "A001",
    nm_brg: "Kopi Bubuk 100g",
    hrg: "15000",
    ket_stok: "ada"
  },
  {
    kd_produk: "A002",
    nm_brg: "Kerupuk Rambak 250g",
    hrg: "40000",
    ket_stok: "habis"
  },
  {
    kd_produk: "A003",
    nm_brg: "Susu Kental Manis",
    hrg: "10000",
    ket_stok: "ada"
  },
  {
    kd_produk: "A004",
    nm_brg: "Gula Pasir 100g",
    hrg: "10000",
    ket_stok: "ada"
  },
  {
    kd_produk: "A005",
    nm_brg: "Telur Ayam Kampung 1kg",
    hrg: "25000",
    ket_stok: "habis"
  }
];

app.get('/', (req, res) => {
  res.json(vendorAData);
});

app.get('/api/vendorA', (req, res) => {
  res.json(vendorAData);
});

module.exports = app;
```

== Endpoint yang Tersedia

Vendor A ini menyediakan dua endpoint utama, yaitu:

*GET /:* Endpoint root yang langsung mengembalikan seluruh data produk. Jadi bisa diakses langsung dari URL dasarnya.

*GET /api/vendorA:* Endpoint spesifik untuk mengambil data Vendor A. Response yang dikasih berupa array of objects dengan struktur data sesuai skema Vendor A.

== Katalog Produk

Vendor A menyediakan 5 produk sembako dengan detail seperti berikut:

*Kopi Bubuk 100g (A001):* Produk kopi bubuk kemasan kecil dengan harga Rp 15.000. Stoknya masih ada. Produk ini termasuk best seller untuk kebutuhan sehari-hari.

*Kerupuk Rambak 250g (A002):* Kerupuk tradisional 250 gram yang dihargai Rp 40.000. Untuk saat ini stoknya lagi habis. Produk ini cukup populer sebagai pelengkap makan.

*Susu Kental Manis (A003):* Produk susu kemasan dengan harga terjangkau Rp 10.000. Stok masih tersedia. Cocok buat campuran minuman atau bahan kue.

*Gula Pasir 100g (A004):* Gula pasir kemasan kecil seharga Rp 10.000. Stoknya ada. Ini produk kebutuhan dapur yang pasti selalu dicari orang.

*Telur Ayam Kampung 1kg (A005):* Telur ayam kampung berkualitas dengan harga Rp 25.000 per kilogram. Saat ini stoknya habis karena permintaannya memang tinggi.

== Fitur Khusus

Implementasi Vendor A ini punya beberapa keunggulan, antara lain:

*CORS Enabled:* Menggunakan middleware CORS supaya bisa diakses dari berbagai origin. Jadi lebih mudah untuk integrasi dengan frontend atau service lain.

*Multiple Endpoints:* Menyediakan dua endpoint yang berbeda untuk fleksibilitas akses data, baik dari root path maupun path API spesifik.

*CommonJS Module:* Pakai module.exports untuk kompatibilitas dengan berbagai environment dan memudahkan proses testing.

*Simple Structure:* Struktur kodenya simpel dan mudah dipahami, cocok banget buat demonstrasi konsep dasar API development.

== URL Deployment dan Testing

API Vendor A sudah berhasil di-deploy ke Vercel dan bisa diakses lewat URL berikut:

```
https://uasinteropabilitas.vercel.app/api/vendorA
```

Endpoint ini sudah production-ready dan bisa langsung digunakan oleh integrator untuk mengambil data produk sembako secara real-time.

=== Hasil Testing

Testing sudah dilakukan untuk memastikan API berfungsi dengan baik. Hasil testing bisa dilihat pada gambar berikut:

#figure(
  image("../images/Keberhasilan Vendor A.png", width: 80%),
  caption: [Hasil Testing Vendor A - Menampilkan 5 produk sembako dengan format data tradisional]
)

Dari hasil testing di atas, bisa kita lihat bahwa:
- Semua 5 produk berhasil ditampilkan dengan lengkap
- Format data sesuai dengan struktur yang sudah direncanakan (kd_produk, nm_brg, hrg, ket_stok)
- Harga dalam format string seperti yang diinginkan
- Status stok "ada" dan "habis" berfungsi dengan baik
- Response time cukup cepat untuk kebutuhan integrasi