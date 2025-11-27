🎬 STEP-BY-STEP TESTING GUIDE
=============================

## ⚠️ PENTING: DATABASE SETUP

Pastikan database sudah di-import sebelum memulai testing!

### Import Database:
1. Buka: http://localhost/phpmyadmin
2. Klik tab "Import" atau "Impor"
3. Pilih file: c:\xampp\htdocs\UTS_Raka_194\database\menu_makanan.sql
4. Klik "Go" atau "Jalankan"
5. Tunggu sampai selesai

**Verify:**
- Buka phpMyAdmin → Database: uts_toko_elektronik_simple
- Cek table "products" → harus ada 16 items
- Jika kosong, ulangi import

═══════════════════════════════════════════════════════════════════════════════

## 🧪 TESTING WORKFLOW (Ikuti Langkah Demi Langkah)

### ✅ TEST 1: HOMEPAGE LOAD

**Step 1.1: Buka Homepage**
```
1. Buka browser (Chrome/Firefox/Edge)
2. Ketik URL: http://localhost/UTS_Raka_194/frontend/index.html
3. Tekan Enter
```

**Expected Result:**
- ✅ Halaman load tanpa error
- ✅ Tampil hero section: "🤤 Selamat Datang!"
- ✅ Ada menu showcase (4 items: Pisang Lumer, Banana Boom, Cireng, Enoki)
- ✅ Navbar atas dengan logo & navigation
- ✅ Tombol "👉 Lihat Menu Lengkap"
- ✅ Cart count = 0 (di navbar kanan)

**Jika Error:**
```
❌ Halaman blank/error
   → Buka DevTools (F12) → Console
   → Lihat error message
   → Check: apakah file ada & path benar?

❌ CSS tidak load (halaman jelek)
   → Refresh page (Ctrl+F5)
   → Check browser cache

❌ Main.js error
   → Buka DevTools → Console
   → Check apakah ada script error
```

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 2: PRODUCT PAGE LOAD

**Step 2.1: Klik "Lihat Menu Lengkap"**
```
1. Dari homepage, klik tombol "👉 Lihat Menu Lengkap"
   (atau langsung buka: http://localhost/UTS_Raka_194/frontend/product.html)
```

**Expected Result:**
- ✅ Page load dengan header "🍽️ Toko Makanan Ringan"
- ✅ Ada 5 filter buttons: "Semua Menu", "🥜 Makanan Ringan", "🍖 Gorengan", "🧃 Minuman", "📦 Paket Hemat"
- ✅ Grid produk dengan 16 kartu
- ✅ Setiap kartu menampilkan:
  - Nama produk
  - Category badge dengan emoji & warna
  - Harga
  - Info stock
  - Tombol "🛒 Tambah ke Keranjang"

**Jika Error:**

```
❌ Produk tidak muncul
   → DevTools → Console → check error
   → Buka URL: http://localhost/UTS_Raka_194/backend/products_list.php
   → Harus return JSON dengan 16 items
   → Jika error, check database import

❌ Filter tidak work
   → Buka DevTools → Console
   → Klik filter button → check console
   → Seharusnya tidak ada error
```

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 3: TAMBAH KE KERANJANG

**Step 3.1: Pilih Produk Pertama - Pisang Lumer**
```
1. Scroll ke bawah
2. Cari kartu "Pisang Lumer" (Rp 15.000)
3. Klik tombol "🛒 Tambah ke Keranjang"
```

**Expected Result:**
- ✅ Button text berubah jadi "✅ Ditambahkan!"
- ✅ Button jadi disabled (tidak bisa diklik) selama 1.5 detik
- ✅ Setelah 1.5s, button kembali normal
- ✅ Cart count di navbar (kanan atas) berubah dari 0 menjadi 1

**Verify di Browser:**
```
DevTools → Application → LocalStorage
Lihat: "cart" 
Value harus: [{"product_id":1,"qty":1}]
```

**Step 3.2: Tambah Pisang Lumer Lagi**
```
1. Klik tombol "🛒 Tambah ke Keranjang" sekali lagi pada kartu Pisang Lumer
```

**Expected Result:**
- ✅ Button berubah "✅ Ditambahkan!" lagi
- ✅ Cart count berubah dari 1 menjadi 2
- ✅ localStorage.cart: [{"product_id":1,"qty":2}]

**Step 3.3: Tambah Produk Lain - Cireng**
```
1. Cari kartu "Cireng" (Rp 12.000)
2. Klik tombol "🛒 Tambah ke Keranjang"
```

**Expected Result:**
- ✅ Cart count berubah dari 2 menjadi 3
- ✅ localStorage.cart: [{"product_id":1,"qty":2},{"product_id":3,"qty":1}]

**Step 3.4: Tambah Satu Lagi - Enoki**
```
1. Cari kartu "Enoki" (Rp 20.000)
2. Klik tombol "🛒 Tambah ke Keranjang"
```

**Expected Result:**
- ✅ Cart count berubah dari 3 menjadi 4
- ✅ localStorage.cart memiliki 3 produk

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 4: BUKA KERANJANG

**Step 4.1: Klik Keranjang di Navbar**
```
1. Lihat navbar atas kanan
2. Ada tombol "🛒 Keranjang" dengan counter
3. Klik tombol tersebut
```

**Expected Result:**
- ✅ Page berubah ke cart.html
- ✅ Header: "🛒 Keranjang Belanja"
- ✅ Tampil item list:

```
ITEM LIST          │ SUMMARY
───────────────────┼─────────────────
Pisang Lumer       │ Item: 3 produk
Rp 15.000 × 2      │ Qty: 4 item
= Rp 30.000 [✕]   │ 
                   │ Total:
Cireng             │ Rp 74.000
Rp 12.000 × 1      │
= Rp 12.000 [✕]   │ [✅ Proses Checkout]
                   │ [🗑️ Kosongkan Keranjang]
Enoki              │
Rp 20.000 × 1      │
= Rp 20.000 [✕]   │
```

**Verify:**
- ✅ Total harga = 30.000 + 12.000 + 20.000 = 62.000 (JANGAN LUPA: dari 16 items)

**Jika berbeda, hitung ulang**

**Step 4.2: Test Remove Item**
```
1. Klik tombol "✕" di samping item "Cireng"
```

**Expected Result:**
- ✅ Item "Cireng" hilang dari list
- ✅ Total berubah dari 62.000 menjadi 50.000
- ✅ localStorage.cart: [{"product_id":1,"qty":2},{"product_id":4,"qty":1}]
- ✅ Cart count navbar berubah dari 4 menjadi 3

**Step 4.3: Add Back Cireng**
```
1. Klik "← Kembali ke Menu"
2. Cari kartu Cireng
3. Klik "Tambah ke Keranjang"
4. Klik "🛒 Keranjang" di navbar
```

**Expected Result:**
- ✅ Cireng kembali di cart
- ✅ Total kembali jadi 62.000

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 5: CHECKOUT PROCESS

**Step 5.1: Persiapan**
```
1. Pastikan cart page terbuka
2. Pastikan ada 3 items di keranjang:
   - Pisang Lumer × 2 = Rp 30.000
   - Cireng × 1 = Rp 12.000
   - Enoki × 1 = Rp 20.000
   TOTAL = Rp 62.000
3. DevTools masih open untuk monitoring
```

**Step 5.2: Klik Checkout**
```
1. Scroll ke bawah
2. Klik tombol besar "✅ Proses Checkout"
```

**Expected Result:**
- ✅ Browser mengirim POST request ke /backend/checkout.php
- ✅ Alert muncul: "✅ Pesanan berhasil! ID Transaksi: 1"
- ✅ Klik OK
- ✅ Cart page otomatis update:
  - Items hilang
  - Tampil "🛒 Keranjang Anda Kosong"
  - Tombol "[🍌 Lihat Menu]" tampil

**Verify DevTools Network:**
```
1. DevTools → Network tab
2. Cari request ke: checkout.php
3. Status: 200 OK
4. Response harus:
{
  "ok": true,
  "transaction_id": 1
}
```

**Jika Error Alert:**
```
❌ "Keranjang masih kosong!"
   → Cart kosong, tambah items dulu

❌ "Gagal: ..."
   → Ada error di backend
   → Buka DevTools → Console
   → Lihat error message
   → Check database connection
```

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 6: VERIFY DATABASE CHANGES

**Step 6.1: Cek Database**
```
1. Buka: http://localhost/phpmyadmin
2. Select database: uts_toko_elektronik_simple
```

**Step 6.2: Check Transactions Table**
```
1. Click table: transactions
2. Lihat data
3. Harus ada 1 record:
   - id: 1
   - user_id: 1
   - total: 62000 (atau sesuai total cart)
   - created_at: current timestamp
```

**Step 6.3: Check Transaction_Items Table**
```
1. Click table: transaction_items
2. Lihat data
3. Harus ada 3 records:
   - ID 1: transaction_id=1, product_id=1, qty=2, price=15000
   - ID 2: transaction_id=1, product_id=3, qty=1, price=12000
   - ID 3: transaction_id=1, product_id=4, qty=1, price=20000
```

**Step 6.4: Check Products Table (Stock Update)**
```
1. Click table: products
2. Lihat data
3. Stock harus berkurang:
   - Product ID 1 (Pisang Lumer): 50 - 2 = 48 ✅
   - Product ID 3 (Cireng): 60 - 1 = 59 ✅
   - Product ID 4 (Enoki): 40 - 1 = 39 ✅
```

**Jika stock tidak berkurang:**
```
❌ Kemungkinan:
   - Transaksi tidak berhasil di backend
   - Error di Transaction::checkout()
   - Check server logs / error log

Solusi:
   - Cek backend/classes/Transaction.php
   - Buka DevTools → check response
   - Run test ulang
```

═══════════════════════════════════════════════════════════════════════════════

### ✅ TEST 7: SECOND CHECKOUT (Test Ulang)

**Step 7.1: Fresh Start**
```
1. Kembali ke product.html
2. Clear browser localStorage:
   DevTools → Application → LocalStorage → delete "cart"
3. Atau close browser & buka baru
```

**Step 7.2: Buat Order Baru**
```
1. Pilih item lain, misal:
   - Banana Boom × 1 = Rp 18.000
   - Es Teh Manis × 2 = Rp 16.000
   Total = Rp 34.000

2. Buka cart
3. Klik checkout
```

**Expected Result:**
- ✅ Alert: "Pesanan berhasil! ID Transaksi: 2"
- ✅ Database:
   - transactions: ada record ID 2
   - transaction_items: ada 2 items baru
   - products: stock berkurang:
     - Product 2 (Banana Boom): 45 - 1 = 44
     - Product 9 (Es Teh Manis): 100 - 2 = 98

═══════════════════════════════════════════════════════════════════════════════

## 📊 MONITORING CHECKLIST

Setiap kali testing, pastikan:

✅ Browser Console
  - [ ] Tidak ada error message (hanya warning OK)
  - [ ] addToCart logged (jika ada console.log)
  - [ ] API response success

✅ Browser DevTools Network
  - [ ] products_list.php → 200 OK
  - [ ] checkout.php → 200 OK
  - [ ] Response JSON valid

✅ Browser Storage
  - [ ] localStorage.cart ada & valid
  - [ ] updateCount() work
  - [ ] Cart count navbar accurate

✅ Database
  - [ ] transactions table ada record
  - [ ] transaction_items ada items
  - [ ] products stock berkurang
  - [ ] Tidak ada duplicate records

═══════════════════════════════════════════════════════════════════════════════

## 🐛 COMMON ISSUES & SOLUTIONS

### ❌ Issue: "Produk tidak muncul di product.html"

**Diagnosis:**
```
1. Buka URL: http://localhost/UTS_Raka_194/backend/products_list.php
2. Jika muncul error atau kosong → database problem
3. Jika muncul JSON tapi tidak di-render → JavaScript problem
```

**Solution:**
```
1. Check database import:
   - phpMyAdmin → products table
   - Harus ada 16 items
   - Jika kosong, re-import menu_makanan.sql

2. Check JavaScript:
   - DevTools → Console → check error
   - Cek product.html file ada & intact

3. Check API endpoint:
   - Buka backend/products_list.php
   - Pastikan file tidak corrupt
```

### ❌ Issue: "Cart tidak menyimpan item"

**Diagnosis:**
```
1. DevTools → Application → LocalStorage
2. Lihat apakah "cart" key ada
3. Jika tidak ada → localStorage tidak work
```

**Solution:**
```
1. Check browser support:
   - Gunakan browser modern (Chrome, Firefox, Edge)
   - Jangan private/incognito mode

2. Check main.js:
   - Pastikan file ada & loaded
   - Buka DevTools → check script load

3. Clear & retry:
   - Delete localStorage.cart
   - Add item again
```

### ❌ Issue: "Checkout gagal"

**Diagnosis:**
```
1. DevTools → Network → checkout.php
2. Lihat response:
   - Status 200 OK tapi response error
   - Status 500 → server error
   - Status 404 → file tidak ada
```

**Solution:**
```
1. Check backend/checkout.php ada & readable
2. Check database connection
3. Check Transaction class ada di backend/classes/
4. Run phpMyAdmin test:
   - Create test transaction manually
   - Verify SQL working

5. Check server error log:
   - Windows: htdocs/../error.log
   - Or check Apache error_log
```

### ❌ Issue: "Stock tidak berkurang"

**Diagnosis:**
```
1. phpMyAdmin → products table
2. Check product stock sebelum & sesudah checkout
3. Jika tidak berubah → update query error
```

**Solution:**
```
1. Check Transaction::checkout() method
2. Verify SQL UPDATE statement correct
3. Check database user has UPDATE privilege
4. Test UPDATE manually:
   UPDATE products SET stock = stock - 1 WHERE id = 1;
```

═══════════════════════════════════════════════════════════════════════════════

## ✅ FINAL VERIFICATION CHECKLIST

Sebelum declare "COMPLETE", pastikan SEMUA ini work:

┌─────────────────────────────────────────┐
│ ✅ HOMEPAGE                             │
├─────────────────────────────────────────┤
│ [ ] Load tanpa error                    │
│ [ ] Hero section tampil                 │
│ [ ] Menu showcase ada                   │
│ [ ] Cart count = 0                      │
│ [ ] Navigation work                     │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ ✅ PRODUCT PAGE                         │
├─────────────────────────────────────────┤
│ [ ] 16 produk muncul                    │
│ [ ] Filter kategori work                │
│ [ ] Setiap produk ada button            │
│ [ ] Product info lengkap                │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ ✅ CART FUNCTIONALITY                   │
├─────────────────────────────────────────┤
│ [ ] Add to cart work                    │
│ [ ] Cart count update                   │
│ [ ] localStorage persist                │
│ [ ] Cart page load correct              │
│ [ ] Remove item work                    │
│ [ ] Total harga correct                 │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ ✅ CHECKOUT                             │
├─────────────────────────────────────────┤
│ [ ] Checkout button work                │
│ [ ] API response success                │
│ [ ] Alert show transaction ID           │
│ [ ] Cart clear after checkout           │
│ [ ] Database record created             │
│ [ ] Stock berkurang correct             │
└─────────────────────────────────────────┘

═══════════════════════════════════════════════════════════════════════════════

## 🎉 ALL TESTS PASSED!

Jika semua checklist ✅, maka:

✅ Aplikasi siap untuk production
✅ Workflow complete: Pilih Menu → Checkout
✅ Database working correctly
✅ All features functional
✅ Ready for submission!

═══════════════════════════════════════════════════════════════════════════════

**Testing Date:** ________________
**Tester Name:** ________________
**Status:** [ ] PASS [ ] FAIL
**Notes:** ________________________________________________________________________

═══════════════════════════════════════════════════════════════════════════════
