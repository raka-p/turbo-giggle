📋 WORKFLOW TESTING CHECKLIST - UTS TOKO MAKANAN RINGAN
=======================================================

## 🔧 SETUP AWAL

### Langkah 1: Clear Browser Cache
```
1. Buka browser DevTools (F12)
2. Console tab
3. Copy-paste: localStorage.clear()
4. Tekan Enter
5. Close DevTools (F12)
6. Refresh halaman (Ctrl+F5)
```

### Langkah 2: Verifikasi Database
```
1. Buka HeidiSQL
2. Lihat database: uts_makanan
3. Check tabel "products" - harus ada 16 items
4. Check tabel "users" - harus ada 2 users (id=1, id=2)
```

---

## ✅ TEST 1: LOGIN WORKFLOW

### A. Clear localStorage & Go to Login
```
URL: http://localhost/UTS_Raka_194/frontend/login.html
```

**Expected Result:**
- ✅ Login page muncul
- ✅ 2 pilihan: Member Login & Owner Login
- ✅ Form: Username, Password, Submit button

### B. Login sebagai Member
```
Username: user1
Password: password
Click: 🔓 Login
```

**Expected Result:**
- ✅ Alert: "✅ Login berhasil! Redirecting..."
- ✅ Redirect ke index.html (homepage)
- ⏱️ Tunggu 1-2 detik untuk loading

### C. Verify Homepage Loaded
```
Seharusnya muncul:
- 🍌 Header: "Toko Makanan Ringan"
- 🤤 Hero section: "Selamat Datang!"
- 4 Menu showcase dengan FOTO
- Cart count = 0
- 🚪 Logout button di navbar
```

---

## ✅ TEST 2: PRODUCT PAGE & FILTER

### A. Click "👉 Lihat Menu Lengkap"
Atau buka langsung:
```
URL: http://localhost/UTS_Raka_194/frontend/product.html
```

**Expected Result:**
- ✅ 5 Filter buttons: Semua, Makanan Ringan, Gorengan, Minuman, Paket Hemat
- ✅ 16 produk dalam grid format
- ✅ Setiap produk punya: nama, deskripsi, harga, stok, button "Tambah ke Keranjang"

### B. Test Filter - Makanan Ringan
```
Click button: 🥜 Makanan Ringan
```

**Expected Result:**
- ✅ Button jadi active/terang (scale up)
- ✅ Judul muncul: "🥜 Makanan Ringan"
- ✅ Hanya 4 produk tampil:
  1. Pisang Lumer - Rp 15.000
  2. Banana Boom - Rp 18.000
  3. Cireng - Rp 12.000
  4. Enoki - Rp 20.000

### C. Test Filter - Gorengan
```
Click button: 🍖 Gorengan
```

**Expected Result:**
- ✅ Judul berubah: "🍖 Gorengan"
- ✅ 4 produk gorengan tampil (Tahu, Tempe, Udang, Ayam)

### D. Test Filter - Minuman
```
Click button: 🧃 Minuman
```

**Expected Result:**
- ✅ 4 minuman tampil (Es Teh, Es Jeruk, Jus Mangga, Kopi)

### E. Test Filter - Paket Hemat
```
Click button: 📦 Paket Hemat
```

**Expected Result:**
- ✅ 4 paket tampil

### F. Reset to Semua Menu
```
Click button: Semua Menu
```

**Expected Result:**
- ✅ Semua 16 produk tampil kembali
- ✅ Judul hilang
- ✅ Button Semua jadi active

---

## ✅ TEST 3: ADD TO CART

### A. Klik "Tambah ke Keranjang" Pisang Lumer
```
Dari product page, cari Pisang Lumer (Rp 15.000)
Click: 🛒 Tambah ke Keranjang
```

**Expected Result:**
- ✅ Button berubah: "✅ Ditambahkan!" (warna berubah)
- ✅ Button disabled selama 1.5 detik
- ✅ Cart count navbar: 0 → 1
- ✅ localStorage.cart = [{"product_id":1,"qty":1}]

### B. Tambah Pisang Lumer Lagi
```
Pada item Pisang Lumer yang sama
Click: 🛒 Tambah ke Keranjang (lagi)
```

**Expected Result:**
- ✅ Cart count: 1 → 2
- ✅ localStorage.cart = [{"product_id":1,"qty":2}]
  (qty berubah dari 1 menjadi 2)

### C. Tambah Cireng (Filter ke Makanan Ringan)
```
Click: 🥜 Makanan Ringan
Cari Cireng (Rp 12.000)
Click: 🛒 Tambah ke Keranjang
```

**Expected Result:**
- ✅ Cart count: 2 → 3
- ✅ localStorage.cart = [{"product_id":1,"qty":2},{"product_id":3,"qty":1}]

### D. Tambah Es Teh Manis (Filter ke Minuman)
```
Click: 🧃 Minuman
Cari Es Teh Manis (Rp 8.000)
Click: 🛒 Tambah ke Keranjang
```

**Expected Result:**
- ✅ Cart count: 3 → 4
- ✅ localStorage sekarang punya 3 produk berbeda

**Verify localStorage:**
```
DevTools → Application → LocalStorage
Lihat "cart" entry
Harus ada: 
[
  {"product_id":1,"qty":2},
  {"product_id":3,"qty":1},
  {"product_id":9,"qty":1}
]
```

---

## ✅ TEST 4: CART PAGE & REVIEW

### A. Click Keranjang di navbar
```
URL: http://localhost/UTS_Raka_194/frontend/cart.html
atau click icon 🛒 Keranjang (4) di navbar
```

**Expected Result:**
```
┌─────────────────────────────────────┐
│  🛒 Keranjang Belanja               │
├─────────────────────────────────────┤
│                                     │
│  Pisang Lumer                       │
│  Rp 15.000 × 2 = Rp 30.000     [✕] │
│                                     │
│  Cireng                             │
│  Rp 12.000 × 1 = Rp 12.000     [✕] │
│                                     │
│  Es Teh Manis                       │
│  Rp 8.000 × 1 = Rp 8.000       [✕] │
│                                     │
├─────────────────────────────────────┤
│ SUMMARY:                            │
│ Item: 3 produk                      │
│ Qty: 4 item                         │
│ Total: Rp 50.000                    │
│                                     │
│ [✅ Proses Checkout]                │
│ [🗑️ Kosongkan Keranjang]            │
└─────────────────────────────────────┘
```

**Verifikasi:**
- ✅ 3 items tampil dengan nama, harga, qty, subtotal
- ✅ Total = 50.000 (30K + 12K + 8K)
- ✅ Setiap item punya button [✕] untuk remove

### B. Test Remove Item
```
Click [✕] pada Cireng
```

**Expected Result:**
- ✅ Cireng hilang dari list
- ✅ Tersisa 2 items (Pisang Lumer, Es Teh)
- ✅ Total: 50.000 → 38.000 (30K + 8K)
- ✅ localStorage update

### C. Add Cireng Back
```
Dari product.html, add Cireng lagi
(buka product.html, filter Makanan Ringan, add Cireng)
Kembali ke cart.html
```

**Expected Result:**
- ✅ Cireng kembali di list
- ✅ Total: 38.000 → 50.000

---

## ✅ TEST 5: CHECKOUT PROCESS

### A. Persiapan
Pastikan cart page punya 3 items:
```
- Pisang Lumer × 2 = Rp 30.000
- Cireng × 1 = Rp 12.000
- Es Teh × 1 = Rp 8.000
TOTAL = Rp 50.000
```

### B. Klik "✅ Proses Checkout"
```
Click button: ✅ Proses Checkout
```

**Expected Result - Alert:**
```
✅ Pesanan berhasil! ID Transaksi: 1
```

**Click OK**

### C. After Checkout
**Expected Result:**
- ✅ Alert hilang
- ✅ Redirect ke cart page
- ✅ Cart kosong: "🛒 Keranjang Anda Kosong"
- ✅ Button: "[🍌 Lihat Menu]"
- ✅ localStorage.cart dihapus (kosong)

---

## ✅ TEST 6: DATABASE VERIFICATION

### A. Open HeidiSQL & Check Database
```
1. Buka HeidiSQL
2. Select database: uts_makanan
3. Lihat tabel: transactions
```

### B. Check Transactions Table
**Harusnya ada 1 record:**
```
ID: 1
user_id: 1
total: 50000
created_at: [current timestamp]
```

### C. Check transaction_items Table
**Harusnya ada 3 records:**
```
1. ID: 1, transaction_id: 1, product_id: 1, qty: 2, price: 15000
2. ID: 2, transaction_id: 1, product_id: 3, qty: 1, price: 12000
3. ID: 3, transaction_id: 1, product_id: 9, qty: 1, price: 8000
```

### D. Check Products Table - Stock Update
**Verifikasi stock berkurang:**
```
Product ID 1 (Pisang Lumer):
  BEFORE: 50
  AFTER: 48 (berkurang 2)

Product ID 3 (Cireng):
  BEFORE: 60
  AFTER: 59 (berkurang 1)

Product ID 9 (Es Teh Manis):
  BEFORE: 100
  AFTER: 99 (berkurang 1)
```

✅ **Jika ketiga hal ini tercapai = Database OK!**

---

## ✅ TEST 7: OWNER DASHBOARD

### A. Logout dari Member
```
Dari halaman manapun, click: 🚪 Logout
Confirm: "Yakin ingin logout?"
Click: OK
```

**Expected Result:**
- ✅ localStorage dihapus
- ✅ Redirect ke login.html

### B. Login sebagai Owner
```
1. Click: "🔐 Saya adalah Owner / Admin"
2. Form berubah untuk Owner Login
3. Isi:
   Username: admin
   Password: password
   Kode Owner: OWNER2025
4. Click: 🔓 Login sebagai Owner
```

**Expected Result:**
- ✅ Alert: "✅ Login owner berhasil! Redirecting..."
- ✅ Redirect ke sales.html

### C. Verify Dashboard Loaded
**Harusnya tampil:**
```
┌─────────────────────────────────────┐
│ 📊 Dashboard Penjualan              │
├─────────────────────────────────────┤
│                                     │
│ 💰 Total Revenue: Rp 50.000        │
│ 📦 Total Pesanan: 1                 │
│ 🍽️ Produk Terjual: 4               │
│                                     │
├─────────────────────────────────────┤
│ 🔍 Filter Data                      │
│ [Dari Tanggal] [Sampai] [Status]    │
│                                     │
├─────────────────────────────────────┤
│ 📋 Daftar Transaksi                 │
│ Tabel: ID | User | Tanggal | Item  │
│        1  | User | Today   | 3     │
│                                     │
├─────────────────────────────────────┤
│ 🏆 Produk Paling Laku              │
│ Tabel: Produk | Qty | Total Jual   │
│       Pisang  | 2   | Rp 30.000   │
│       Cireng  | 1   | Rp 12.000   │
│       Es Teh  | 1   | Rp 8.000    │
└─────────────────────────────────────┘
```

**Verifikasi:**
- ✅ 3 stat cards dengan data correct
- ✅ Tabel transaksi menampilkan 1 order
- ✅ Tabel produk menampilkan 3 produk dengan qty dan total

---

## 📝 FINAL CHECKLIST

```
✅ TEST 1: Login workflow
   [ ] Member login work
   [ ] Homepage load dengan menu showcase
   [ ] Cart count = 0
   [ ] Logout button ada

✅ TEST 2: Product page & filter
   [ ] 16 produk tampil
   [ ] 5 filter buttons work
   [ ] Filter Makanan Ringan tampil 4 produk
   [ ] Filter Gorengan tampil 4 produk
   [ ] Filter Minuman tampil 4 produk
   [ ] Filter Paket tampil 4 produk

✅ TEST 3: Add to cart
   [ ] Cart count update
   [ ] localStorage persist
   [ ] qty increment work

✅ TEST 4: Cart page
   [ ] Items tampil dengan nama & harga
   [ ] Total calculation correct
   [ ] Remove item work
   [ ] localStorage update

✅ TEST 5: Checkout
   [ ] Alert success muncul
   [ ] Cart kosong setelah checkout
   [ ] localStorage cleared

✅ TEST 6: Database
   [ ] transactions table punya 1 record
   [ ] transaction_items punya 3 records
   [ ] Products stock berkurang correct

✅ TEST 7: Owner Dashboard
   [ ] Owner login work dengan kode
   [ ] Dashboard load
   [ ] Stats menampilkan data correct
   [ ] Transaksi table visible
   [ ] Produk table visible
```

---

## 🎉 STATUS AKHIR

Jika semua checklist ✅, maka:

**✅ APLIKASI SIAP PRODUCTION!**

---

**MULAI TEST SEKARANG!**

Laporkan hasil setiap test step:
- ✅ PASS
- ❌ FAIL (dengan detail error)

Let's go! 🚀
