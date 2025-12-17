= Implementasi Vendor B (Produk Fashion)

== Deskripsi Vendor B

Vendor B ini dikembangkan oleh Danish Naisyila Azka dan berfungsi menyediakan API untuk produk fashion lokal Banyuwangi. Kalau dibanding Vendor A, API ini pakai struktur data yang lebih modern dengan naming convention internasional dan syntax ES6.

== Struktur Data Vendor B

Format data yang dipakai Vendor B lebih mengikuti standar internasional:

- *sku:* Stock Keeping Unit dengan format seperti "TSHIRT-001", "BAG-002"
- *productName:* Nama produk dalam bahasa Inggris
- *price:* Harga produk dalam format number, bukan string
- *isAvailable:* Status ketersediaan dalam bentuk boolean (true/false)

Pemilihan format seperti ini bikin data lebih mudah diproses secara programmatically, terutama buat operasi perhitungan dan conditional logic.

== Implementasi Kode

Berikut adalah implementasi lengkap dari API Vendor B:

```javascript
import express from "express";
const app = express();

app.get("/api/products", (req, res) => {
  const data = [
    {
      "sku": "TSHIRT-001",
      "productName": "Kaos Ijen Crater",
      "price": 75000,
      "isAvailable": true
    },
    {
      "sku": "BAG-002",
      "productName": "Tas Gunung Kawah Ijen Edition",
      "price": 120000,
      "isAvailable": true
    },
    {
      "sku": "JACKET-003",
      "productName": "Jaket Windbreaker Banyuwangi",
      "price": 200000,
      "isAvailable": false
    }
  ];

  res.json(data);
});

const port = process.env.PORT || 3000;
app.listen(port, () =>
  console.log(`Vendor B running on port ${port}`)
);
```

== Perbedaan dengan Vendor A

Vendor B ini punya beberapa perbedaan yang cukup signifikan dibanding Vendor A, yaitu:

*Modern Syntax:* Pakai ES6 import/export syntax, bukan CommonJS require/module.exports. Ini menunjukkan kalau adopsi standar JavaScript yang dipakai lebih modern.

*Type Consistency:* Field price pakai tipe number, bukan string. Terus field isAvailable pakai boolean, bukan string "ada"/"habis". Jadi lebih type-safe dan mudah diproses.

*International Naming:* Menggunakan nama field yang mengikuti konvensi internasional (sku, productName, isAvailable) dibanding yang lokal (kd_produk, nm_brg, ket_stok).

*Single Endpoint:* Cuma sediakan satu endpoint /api/products aja, gak ada root endpoint seperti Vendor A. Jadi lebih fokus dan spesifik.

== Katalog Produk

Vendor B menyediakan 3 produk fashion dengan tema lokal Banyuwangi, yaitu:

*Kaos Ijen Crater (TSHIRT-001):* Kaos dengan design yang terinspirasi dari Kawah Ijen dengan harga Rp 75.000. Stoknya masih ada. Produk ini cukup populer sebagai oleh-oleh khas Banyuwangi.

*Tas Gunung Kawah Ijen Edition (BAG-002):* Tas travel dengan kapasitas besar seharga Rp 120.000. Stok tersedia. Cocok banget buat pendakian atau jalan-jalan ke destinasi wisata Banyuwangi.

*Jaket Windbreaker Banyuwangi (JACKET-003):* Jaket anti angin premium dengan harga Rp 200.000. Untuk saat ini stoknya habis karena permintaan yang tinggi di musim liburan.

== URL Deployment dan Testing

API Vendor B sudah berhasil di-deploy ke Vercel dan bisa diakses lewat URL berikut:

```
https://vendorb-uas.vercel.app/api/products
```

Endpoint ini sudah production-ready dan terintegrasi dengan API Integrator untuk menyajikan data fashion lokal.