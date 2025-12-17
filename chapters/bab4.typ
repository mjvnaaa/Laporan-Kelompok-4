= Implementasi Vendor C (Produk Kuliner)

== Deskripsi Vendor C

Vendor C ini dikembangkan oleh Nadhifah Afiyah Qurota'ain dan menyediakan API khusus untuk produk kuliner resto. Yang menarik dari API ini adalah penggunaan struktur data nested yang paling kompleks dibanding dua vendor sebelumnya. Jadi di sini ada pemisahan yang cukup jelas antara detail produk dengan informasi harganya.

== Struktur Data Vendor C

Format data dari Vendor C menggunakan nested structure yang lebih advance, dengan susunan seperti ini:

- *id:* ID produk dalam format angka
- *details:* Object nested yang isinya:
  - *name:* Nama menu
  - *category:* Kategori produk ("Food" atau "Drink")
- *pricing:* Object nested yang berisi:
  - *base_price:* Harga dasar sebelum kena pajak
  - *tax:* Nilai pajaknya
- *stock:* Jumlah stok yang tersedia dalam bentuk angka

Struktur nested seperti ini dipilih supaya ada separation of concerns yang lebih baik. Dengan begitu, pengelolaan data yang kompleks jadi lebih mudah dilakukan.

== Implementasi Kode

Berikut ini implementasi lengkap dari API Vendor C:

```javascript
const express = require('express');
const app = express();
const port = 3000;

const products = [
    {
        id: 501,
        details: {
            name: "Nasi Tempong",
            category: 'Food'
        },
        pricing: {
            base_price: 20000,
            tax: 2000
        },
        stock: 50
    },
    {
        id: 502,
        details: {
            name: "Es Teh Manis",
            category: 'Drink'
        },
        pricing: {
            base_price: 5000,
            tax: 500
        },
        stock: 100
    },
    {
        id: 503,
        details: {
            name: "Sate Ayam",
            category: 'Food'
        },
        pricing: {
            base_price: 15000,
            tax: 1500
        },
        stock: 30
    },
    {
        id: 504,
        details: {
            name: "Jus Jambu",
            category: 'Drink'
        },
        pricing: {
            base_price: 12000,
            tax: 1200
        },
        stock: 20
    }
];

app.get('/', (req, res) => {
    res.json({
        message: 'Vendor C API - Resto & Kuliner',
        endpoints: {
            all_product: 'GET /api/products',
            product_by_id: 'GET /api/products/:id',
            example: "GET /api/products/501"
        },
        total_products: products.length,
        available_ids: products.map(p => p.id)
    })
});

// GET /api/products - semua produk
app.get('/api/products', (req, res) => {
    console.log(`[${new Date().toLocaleTimeString()}] GET /api/products`);
    res.json(products);
});

// GET /api/products/:id - produk berdasarkan id
app.get('/api/products/:id', (req, res) => {
    const id = parseInt(req.params.id);
    console.log(`[${new Date().toLocaleTimeString()}] GET /api/products/${id}`);

    const item = products.find(p => p.id === id);
    if (!item) {
        return res.status(404).json({
            success: false,
            error: 'Menu not found',
            message: `Produk dengan ID ${id} tidak ditemukan`
        });
    }
    res.json(item);
});

app.listen(port, () => {
    console.log(`Server berjalan di http://localhost:${port}`);
});

module.exports = app;
```

== Kompleksitas Structure

Vendor C menunjukkan tingkat kompleksitas yang lebih tinggi dibanding vendor lainnya. Beberapa hal yang perlu diperhatikan:

*Nested Objects:* Menggunakan nested structure untuk memisahkan concerns antara details dan pricing. Ini sebenarnya mengikuti best practice dalam data modeling.

*Category System:* Ada implementasi sistem kategori produk (Food/Drink) yang memungkinkan filtering dan kategorisasi lebih baik nantinya.

*Tax Calculation:* Karena ada pemisahan antara base_price dan tax, jadi transparansi harga lebih jelas dan tax reporting juga lebih mudah dilakukan.

*ID-based Lookup:* Tersedia endpoint untuk mengambil produk individual berdasarkan ID, yang mendukung use case untuk menampilkan detail produk.

*Informative Root:* Root endpoint memberikan dokumentasi API dan daftar product IDs yang tersedia, jadi lebih memudahkan pengguna.

== Katalog Produk

Vendor C menyediakan 4 menu kuliner khas dengan rincian sebagai berikut:

*Nasi Tempong (ID 501):* Menu signature dari Banyuwangi dengan harga dasar Rp 20.000 ditambah pajak Rp 2.000, jadi total Rp 22.000. Masuk kategori Food dengan stok 50 porsi. Menu pedas yang memang jadi favorit para wisatawan.

*Es Teh Manis (ID 502):* Minuman segar dengan harga dasar Rp 5.000 plus pajak Rp 500, totalnya Rp 5.500. Kategori Drink dengan stok sampai 100 gelas. Cocok banget buat nemenin makanan pedas.

*Sate Ayam (ID 503):* Menu sate dengan harga dasar Rp 15.000 dan pajak Rp 1.500, jadi total Rp 16.500. Termasuk kategori Food dengan stok 30 porsi. Menu ini cukup populer untuk makan siang.

*Jus Jambu (ID 504):* Jus buah segar dengan harga dasar Rp 12.000 plus pajak Rp 1.200, totalnya Rp 13.200. Kategori Drink dengan stok 20 gelas. Minuman yang sehat dan tentunya menyegarkan.

== URL Deployment dan Testing

API Vendor C sudah berhasil di-deploy ke Vercel dan bisa diakses melalui URL berikut:

```
https://vendor-c-seven.vercel.app/api/products
```

Endpoint ini sudah production-ready dan menyediakan data kuliner khas Banyuwangi dalam format yang cukup comprehensive.

=== Hasil Testing

Testing dilakukan untuk memastikan API dengan struktur nested berfungsi dengan baik. Hasil testing bisa dilihat pada gambar di bawah ini:

#figure(
  image("../images/Keberhasilan Vendor C.png", width: 80%),
  caption: [Hasil Testing Vendor C - Menampilkan 4 menu kuliner dengan struktur data nested]
)

Dari hasil testing tersebut, terlihat bahwa:
- Keempat menu kuliner berhasil ditampilkan dengan struktur nested yang lengkap
- Object details dan pricing terpisah dengan baik sesuai rancangan
- Kategori Food dan Drink berfungsi dengan benar
- Kalkulasi harga dengan pemisahan base_price dan tax sudah tepat
- Stock tracking berjalan dengan baik
- Endpoint by ID dan list all products keduanya berfungsi dengan sempurna