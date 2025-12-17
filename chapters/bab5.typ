= Implementasi API Integrator

== Deskripsi Integrator

API Integrator ini dikembangkan oleh Vina Faizatus Sofita dan merupakan komponen paling krusial dari sistem interoperabilitas yang kita buat. Integrator ini fungsinya sebagai middleware yang menghubungkan ketiga vendor dengan format data berbeda-beda, lalu menggabungkannya jadi satu unified API dengan struktur standar yang konsisten.

== Arsitektur Sistem Integrator

Sistem integrator dirancang dengan arsitektur yang modular supaya mudah dikembangkan lebih lanjut. Berikut penjelasannya:

*Data Fetching Layer:* Menggunakan async/await untuk mengambil data dari ketiga vendor secara parallel dengan Promise.all. Jadi response time-nya jauh lebih cepat dibanding kalau kita fetch satu-satu.

*Transformation Layer:* Setiap vendor punya fungsi processor sendiri yang bertanggung jawab mengubah format asli jadi format standar.

*Error Handling Layer:* Implementasi try-catch yang cukup comprehensive untuk menangani berbagai skenario error, misalnya kalau ada vendor yang lagi down atau bermasalah.

*CORS Layer:* Middleware CORS supaya bisa diakses dari berbagai origin, jadi mendukung integrasi dengan frontend.

== Format Data Standar

Integrator menghasilkan output dengan format unified seperti ini:

```javascript
{
  id: string,           // ID unik dari vendor
  nama: string,         // Nama produk yang sudah dinormalisasi
  harga_final: number,  // Harga final dalam bentuk number
  status: string,       // "Tersedia" atau "Habis"
  sumber: string        // "Vendor A", "Vendor B", atau "Vendor C"
}
```

Format ini dipilih karena beberapa alasan:
- Konsisten untuk semua vendor
- Mudah dipahami dan digunakan
- Type-safe untuk field harga (number, bukan string)
- Informatif dengan field sumber untuk tracking asal data
- Mendukung filtering berdasarkan status ketersediaan

== Implementasi Kode Utama

Berikut bagian-bagian penting dari implementasi API Integrator:

=== Setup Awal dan Konfigurasi

```javascript
const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware CORS
app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header('Access-Control-Allow-Methods', 'GET, OPTIONS');
  res.header('Access-Control-Allow-Headers', 'Content-Type');
  next();
});

// Konfigurasi Vendor URLs
const VENDOR_URLS = {
  A: 'https://uasinteropabilitas.vercel.app/api/vendorA',
  B: 'https://vendorb-uas.vercel.app/api/products',
  C: 'https://vendor-c-seven.vercel.app/api/products'
};
```

=== Fungsi Fetch Data

```javascript
// Fetch function dengan error handling
async function fetchData(url) {
  try {
    const response = await fetch(url);
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    return await response.json();
  } catch (error) {
    console.error(`Error fetching ${url}:`, error.message);
    return [];
  }
}
```

Fungsi ini menangani HTTP errors dan network failures dengan graceful degradation. Jadi kalau ada error, dia return empty array supaya tidak mengganggu vendor lain yang berhasil.

== Processor Functions

=== Processor Vendor A

```javascript
function processVendorA(data) {
  if (!Array.isArray(data)) return [];
  return data.map(item => ({
    id: item.kd_produk || 'A-unknown',
    nama: item.nm_brg || 'Produk A',
    harga_final: Math.round((parseInt(item.hrg) || 0) * 0.9),
    status: item.ket_stok === "ada" ? "Tersedia" : "Habis",
    sumber: "Vendor A"
  }));
}
```

*Transformasi yang dilakukan:*
- Mapping `kd_produk` ke `id`
- Mapping `nm_brg` ke `nama`
- Parsing string `hrg` jadi number dan apply diskon 10%
- Transform `ket_stok` ("ada"/"habis") jadi status standar ("Tersedia"/"Habis")
- Menambahkan field `sumber` untuk tracking

=== Processor Vendor B

```javascript
function processVendorB(data) {
  if (!Array.isArray(data)) return [];
  return data.map(item => ({
    id: item.sku || 'B-unknown',
    nama: item.productName || 'Product B',
    harga_final: Number(item.price) || 0,
    status: item.isAvailable ? "Tersedia" : "Habis",
    sumber: "Vendor B"
  }));
}
```

*Transformasi yang dilakukan:*
- Mapping `sku` ke `id`
- Mapping `productName` ke `nama`
- Langsung gunakan `price` (sudah dalam bentuk number)
- Convert boolean `isAvailable` ke string status
- Menambahkan field `sumber`

=== Processor Vendor C

```javascript
function processVendorC(data) {
  if (!Array.isArray(data)) return [];
  return data.map(item => {
    const pricing = item.pricing || item.princing || {};
    const base = pricing.base_price || pricing.base_prince || 0;
    const tax = pricing.tax || 0;
    let nama = item.details?.name || 'Menu C';
    if (item.details?.category === "Food")
      nama += " (Recommended)";

    return {
      id: item.id?.toString() || 'C-unknown',
      nama: nama,
      harga_final: base + tax,
      status: (item.stock > 0) ? "Tersedia" : "Habis",
      sumber: "Vendor C"
    };
  });
}
```

*Transformasi yang dilakukan:*
- Extract `id` dari nested structure dan convert ke string
- Extract `name` dari `details.name`
- Kalkulasi `harga_final` dari `base_price + tax`
- Logic khusus: tambah label "(Recommended)" untuk kategori Food
- Convert stock number ke status string
- Handle typo fallback (mengantisipasi kemungkinan typo di data vendor)

== Endpoints yang Tersedia

=== Root Endpoint

```javascript
app.get('/', (req, res) => {
  res.json({
    message: 'Integrator API - UAS Interoperabilitas',
    endpoints: {
      integrate: '/api/integrate',
      vendor: '/api/vendor/:name',
      health: '/api/health'
    }
  });
});
```

Endpoint ini menyediakan dokumentasi dasar tentang API yang tersedia.

=== Health Check Endpoint

```javascript
app.get('/api/health', async (req, res) => {
  const status = {};
  for (const [vendor, url] of Object.entries(VENDOR_URLS)) {
    try {
      await fetch(url, { signal: AbortSignal.timeout(5000) });
      status[vendor] = 'connected';
    } catch {
      status[vendor] = 'disconnected';
    }
  }
  res.json({ status: 'ok', vendors: status });
});
```

Endpoint untuk monitoring kesehatan koneksi ke semua vendor dengan timeout 5 detik. Berguna banget untuk mendeteksi kalau ada vendor yang bermasalah.

=== Individual Vendor Endpoint

```javascript
app.get('/api/vendor/:name', async (req, res) => {
  const vendor = req.params.name.toUpperCase();
  if (!VENDOR_URLS[vendor])
    return res.status(404).json({ error: 'Vendor not found' });

  try {
    const data = await fetchData(VENDOR_URLS[vendor]);
    let processed;
    if (vendor === 'A') processed = processVendorA(data);
    else if (vendor === 'B') processed = processVendorB(data);
    else processed = processVendorC(data);

    res.json({ vendor, data: processed });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});
```

Endpoint untuk akses data individual vendor yang sudah ditransformasi. Berguna kalau kita cuma butuh data dari satu vendor tertentu saja.

=== Main Integration Endpoint

```javascript
app.get('/api/integrate', async (req, res) => {
  try {
    // Fetch parallel dari semua vendor
    const [dataA, dataB, dataC] = await Promise.all([
      fetchData(VENDOR_URLS.A),
      fetchData(VENDOR_URLS.B),
      fetchData(VENDOR_URLS.C)
    ]);

    // Process data dari setiap vendor
    const processedA = processVendorA(dataA);
    const processedB = processVendorB(dataB);
    const processedC = processVendorC(dataC);

    // Combine dan ensure type consistency
    const result = [...processedA, ...processedB, ...processedC]
      .map(item => ({
        id: item.id,
        nama: item.nama,
        harga_final: Number(item.harga_final),
        status: String(item.status),
        sumber: item.sumber
      }));

    res.json(result);
  } catch (error) {
    res.status(500).json({
      error: 'Integration failed',
      message: error.message
    });
  }
});
```

Ini adalah endpoint utama yang mengintegrasikan data dari ketiga vendor. Semua data di-fetch bersamaan, lalu di-transform, kemudian digabung jadi satu array.

== Error Handling Strategy

Strategi penanganan error yang diterapkan meliputi beberapa level:

*Network Level:* Catch network errors di fungsi fetchData. Kalau ada masalah koneksi, return empty array.

*Parsing Level:* Validate array type sebelum processing. Pastikan data yang masuk benar-benar array.

*Application Level:* Try-catch di main endpoint untuk handle unexpected errors yang mungkin terjadi.

*Fallback Values:* Default values untuk missing fields mencegah null/undefined errors yang bisa bikin aplikasi crash.

== URL Deployment dan Testing

API Integrator sudah berhasil di-deploy ke Vercel dan dapat diakses melalui URL berikut:

```
https://uasintegrator.vercel.app/api/integrate
```

Endpoint ini merupakan unified API yang menggabungkan data dari Vendor A (sembako), Vendor B (fashion), dan Vendor C (kuliner) dalam format standar yang konsisten.

=== Hasil Testing Integrasi

Testing dilakukan untuk memastikan integrasi dari ketiga vendor berfungsi dengan sempurna. Hasil testing bisa dilihat pada gambar di bawah ini:

#figure(
  image("../images/Keberhasilan Vendor D.png", width: 80%),
  caption: [Hasil Testing API Integrator - Menampilkan data terintegrasi dari ketiga vendor dalam format unified]
)

Dari hasil testing tersebut, dapat dilihat bahwa:
- Data dari ketiga vendor berhasil digabungkan dalam satu response
- Total produk yang ditampilkan: 12 items (5 dari Vendor A + 3 dari Vendor B + 4 dari Vendor C)
- Format data sudah unified dengan field: id, nama, harga_final, status, dan sumber
- Transformasi data berjalan dengan baik:
  - Vendor A: Harga sudah dikurangi 10% (diskon)
  - Vendor B: Data langsung digunakan tanpa modifikasi harga
  - Vendor C: Harga sudah dijumlahkan (base_price + tax), menu Food dapat label "(Recommended)"
- Field sumber dengan jelas menunjukkan asal data masing-masing produk
- Tidak ada error atau missing data dari ketiga vendor
- Response time cukup cepat berkat parallel fetching
- API stabil dan siap untuk production use