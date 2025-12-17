= Testing dan Quality Assurance

== Strategi Testing

Testing dilakukan secara comprehensive untuk memastikan setiap komponen sistem berfungsi dengan baik, baik secara individual maupun terintegrasi.

== Testing Individual Vendor

=== Testing Vendor A

Vendor A di-test untuk memastikan format data traditional berfungsi dengan baik:

*Test Endpoint Availability:*
```bash
GET https://uasinteropabilitas.vercel.app/api/vendorA
Expected: HTTP 200 OK
Response: Array of 5 products
```

*Test Data Structure:*
Memverifikasi setiap product memiliki field: kd_produk, nm_brg, hrg (string), ket_stok.

*Test Stock Status:*
- Products dengan ket_stok "ada": A001, A003, A004
- Products dengan ket_stok "habis": A002, A005

*Test Price Format:*
Semua hrg dalam string format, contoh: "15000", "40000"

=== Testing Vendor B

Vendor B di-test untuk memastikan modern format berfungsi dengan benar:

*Test Endpoint Availability:*
```bash
GET https://vendorb-uas.vercel.app/api/products
Expected: HTTP 200 OK
Response: Array of 3 products
```

*Test Data Structure:*
Memverifikasi setiap product memiliki field: sku, productName, price (number), isAvailable (boolean).

*Test Type Consistency:*
- price harus berupa number, bukan string
- isAvailable harus berupa boolean true/false

*Test Availability:*
- Available products: TSHIRT-001, BAG-002
- Unavailable products: JACKET-003

=== Testing Vendor C

Vendor C di-test untuk memastikan nested structure berfungsi dengan baik:

*Test Endpoint Availability:*
```bash
GET https://vendor-c-seven.vercel.app/api/products
Expected: HTTP 200 OK
Response: Array of 4 products
```

*Test Nested Structure:*
Memverifikasi structure: id, details (name, category), pricing (base_price, tax), stock.

*Test Category Distribution:*
- Food category: 501 (Nasi Tempong), 503 (Sate Ayam)
- Drink category: 502 (Es Teh Manis), 504 (Jus Jambu)

*Test Price Calculation:*
Verify total = base_price + tax untuk setiap product.

*Test Stock Values:*
Semua products memiliki stock > 0, yang menandakan tersedia.

== Testing API Integrator

=== Test Health Check

*Endpoint:* GET /api/health

*Expected Response:*
```json
{
  "status": "ok",
  "vendors": {
    "A": "connected",
    "B": "connected",
    "C": "connected"
  }
}
```

*Test Scenarios:*
- All vendors up: semua status menunjukkan "connected"
- One vendor down: vendor tersebut status "disconnected", yang lain tetap "connected"
- Network timeout: vendor yang affected menunjukkan "disconnected"

=== Test Individual Vendor Access

*Test Vendor A Access:*
```bash
GET /api/vendor/a
Expected: Processed data dari Vendor A dengan format unified
```

*Test Vendor B Access:*
```bash
GET /api/vendor/b
Expected: Processed data dari Vendor B dengan format unified
```

*Test Vendor C Access:*
```bash
GET /api/vendor/c
Expected: Processed data dari Vendor C dengan format unified
```

*Test Invalid Vendor:*
```bash
GET /api/vendor/x
Expected: HTTP 404 dengan error message "Vendor not found"
```

=== Test Main Integration Endpoint

*Endpoint:* GET /api/integrate

*Expected Behavior:*
- Fetch data dari ketiga vendor secara parallel
- Transform semua data ke format unified
- Combine results dalam single array
- Return consistent format untuk semua products

*Verification Points:*
- Total products: 12 items (5 dari A + 3 dari B + 4 dari C)
- Setiap item memiliki field: id, nama, harga_final (number), status (string), sumber
- Field sumber dengan benar mengidentifikasi "Vendor A", "Vendor B", atau "Vendor C"

== Testing Data Transformation

=== Test Vendor A Transformation

*Input Format:*
```json
{
  "kd_produk": "A001",
  "nm_brg": "Kopi Bubuk 100g",
  "hrg": "15000",
  "ket_stok": "ada"
}
```

*Expected Output:*
```json
{
  "id": "A001",
  "nama": "Kopi Bubuk 100g",
  "harga_final": 13500,
  "status": "Tersedia",
  "sumber": "Vendor A"
}
```

*Transformations Verified:*
- kd_produk menjadi id (string preserved)
- nm_brg menjadi nama (string preserved)
- hrg menjadi harga_final (parsed to number, 10% discount applied)
- ket_stok "ada" menjadi status "Tersedia"
- Added field "sumber" dengan value "Vendor A"

*Discount Calculation Test:*
- Original 15000 menjadi Final 13500 (dengan faktor 0.9)
- Original 40000 menjadi Final 36000 (dengan faktor 0.9)
- Original 10000 menjadi Final 9000 (dengan faktor 0.9)

=== Test Vendor B Transformation

*Input Format:*
```json
{
  "sku": "TSHIRT-001",
  "productName": "Kaos Ijen Crater",
  "price": 75000,
  "isAvailable": true
}
```

*Expected Output:*
```json
{
  "id": "TSHIRT-001",
  "nama": "Kaos Ijen Crater",
  "harga_final": 75000,
  "status": "Tersedia",
  "sumber": "Vendor B"
}
```

*Transformations Verified:*
- sku menjadi id (string preserved)
- productName menjadi nama (string preserved)
- price menjadi harga_final (number preserved, no discount)
- isAvailable true menjadi status "Tersedia"
- isAvailable false menjadi status "Habis"
- Added field "sumber" dengan value "Vendor B"

=== Test Vendor C Transformation

*Input Format:*
```json
{
  "id": 501,
  "details": {
    "name": "Nasi Tempong",
    "category": "Food"
  },
  "pricing": {
    "base_price": 20000,
    "tax": 2000
  },
  "stock": 50
}
```

*Expected Output:*
```json
{
  "id": "501",
  "nama": "Nasi Tempong (Recommended)",
  "harga_final": 22000,
  "status": "Tersedia",
  "sumber": "Vendor C"
}
```

*Transformations Verified:*
- id (number) menjadi id (string via toString())
- details.name menjadi nama (extracted from nested)
- category "Food" akan append "(Recommended)" ke nama
- category "Drink" tidak ada modifikasi ke nama
- base_price + tax menjadi harga_final (20000 + 2000 = 22000)
- stock > 0 menjadi status "Tersedia"
- stock === 0 menjadi status "Habis"
- Added field "sumber" dengan value "Vendor C"

*Category Logic Test:*
- Food items: mendapat suffix "(Recommended)"
- Drink items: tanpa suffix
- Verified: 501, 503 punya suffix; 502, 504 tidak

== Testing Error Handling

=== Test Network Errors

*Scenario: Vendor Tidak Tersedia*
- Simulate vendor down
- Expected: Integrator tetap melanjutkan process dengan data dari vendors yang available
- Verify: Empty array returned untuk vendor yang down, tidak crash entire system

*Scenario: Network Timeout*
- Simulate slow network response
- Expected: Request timeout setelah threshold
- Verify: Graceful handling tanpa blocking other requests

=== Test Data Validation

*Scenario: Missing Fields*
- Test dengan data incomplete dari vendor
- Expected: Default values applied (misalnya "unknown" untuk missing id)
- Verify: Tidak ada application crash

*Scenario: Invalid Data Types*
- Test dengan hrg non-numeric di Vendor A
- Expected: Parsed dengan fallback ke 0
- Verify: harga_final tetap berupa number yang valid

*Scenario: Empty Response*
- Test ketika vendor return empty array
- Expected: Tidak ada error, return hasil kosong untuk vendor tersebut
- Verify: Data vendors lain tetap di-process

== Kesimpulan Testing

Semua komponen sistem telah di-test secara menyeluruh dan berfungsi sesuai yang diharapkan. Integration testing menunjukkan sistem mampu menangani heterogeneous data sources dengan error handling yang robust dan performa yang baik. Sistem sudah siap untuk production deployment.