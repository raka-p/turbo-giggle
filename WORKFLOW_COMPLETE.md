📋 WORKFLOW LENGKAP: PILIH MENU → CHECKOUT
=============================================

## 🎯 OVERVIEW

Workflow lengkap dari awal hingga checkout selesai:

```
1. Homepage (index.html)
        ↓
2. Lihat Menu (product.html)
        ↓
3. Pilih & Tambah ke Keranjang
        ↓
4. Lihat Keranjang (cart.html)
        ↓
5. Review Order
        ↓
6. Checkout ✅
```

═══════════════════════════════════════════════════════════════════════════════

## 📱 STEP 1: MULAI DARI HOMEPAGE

📍 URL: http://localhost/UTS_Raka_194/frontend/index.html

**Yang Anda Lihat:**
- Hero banner dengan judul "Selamat Datang"
- Menu showcase (4 item unggulan)
- Tombol "Lihat Menu Lengkap"
- Navbar dengan link ke menu & cart

**Apa yang Terjadi:**
- main.js diload untuk fungsi cart
- updateCount() dipanggil untuk tampilkan cart count

═══════════════════════════════════════════════════════════════════════════════

## 🍽️ STEP 2: PILIH MENU

📍 URL: http://localhost/UTS_Raka_194/frontend/product.html

**Fitur di Halaman Ini:**
1. ✅ Filter kategori (5 tombol)
2. ✅ Grid produk dengan 16 items
3. ✅ Setiap card menampilkan:
   - Nama produk
   - Kategori badge
   - Harga
   - Stock info
   - Tombol "Tambah ke Keranjang"

**Script yang Berjalan:**

```javascript
// 1. Load semua produk dari API
fetch('/UTS_Raka_194/backend/products_list.php')
  .then(r => r.json())
  .then(data => {
    allProducts = data;          // Simpan di variable
    displayProducts(allProducts); // Tampilkan semua
  });

// 2. User klik filter kategori
filterCategory(categoryId)       // Ambil hanya kategori tertentu

// 3. Display products dengan parameter filtered
displayProducts(filteredArray)   // Render product cards

// 4. User klik "Tambah ke Keranjang"
addToCart(productId)            // Dari main.js
```

**Data Flow:**

```
GET /backend/products_list.php
       ↓
Returns JSON:
[
  {
    "id": 1,
    "category_id": 1,
    "code": "MK001",
    "name": "Pisang Lumer",
    "price": "15000.00",
    "stock": 50,
    "category": "Makanan Ringan"
  },
  ...
]
       ↓
Display di kartu produk
       ↓
User pilih & klik "Tambah"
```

═══════════════════════════════════════════════════════════════════════════════

## 🛒 STEP 3: TAMBAH KE KERANJANG

**Yang Terjadi di Backend (main.js):**

```javascript
function addToCart(id) {
  let cart = getCart();              // Ambil cart lama dari localStorage
  
  let idx = cart.findIndex(x => x.product_id === id);
  
  if (idx > -1) {
    // Produk sudah ada, tambah quantity
    cart[idx].qty += 1;
  } else {
    // Produk baru, tambah ke cart
    cart.push({ product_id: id, qty: 1 });
  }
  
  saveCart(cart);                    // Simpan ke localStorage
  
  // Visual feedback
  Button text berubah "✅ Ditambahkan!"
  Button disabled selama 1.5 detik
}
```

**LocalStorage Structure:**

```javascript
// Sebelum tambah
localStorage.cart = "[]"

// Setelah tambah produk 1 qty 1
localStorage.cart = '[{"product_id": 1, "qty": 1}]'

// Setelah tambah produk 2 qty 1
localStorage.cart = '[{"product_id": 1, "qty": 1}, {"product_id": 3, "qty": 1}]'

// Setelah tambah produk 1 lagi (qty jadi 2)
localStorage.cart = '[{"product_id": 1, "qty": 2}, {"product_id": 3, "qty": 1}]'
```

**Cart Count Update:**

```javascript
// Dipanggil setiap kali cart berubah
function updateCount() {
  const el = document.getElementById('cartCount');
  if (el) {
    // Hitung total quantity
    const count = getCart().reduce((sum, item) => sum + item.qty, 0);
    el.textContent = count;  // Tampilkan di navbar
  }
}
```

═══════════════════════════════════════════════════════════════════════════════

## 🔍 STEP 4: BUKA KERANJANG

📍 URL: http://localhost/UTS_Raka_194/frontend/cart.html

**Apa yang Terjadi:**

1. **Load product details dari API:**

```javascript
async function loadProductNames() {
  return fetch('/UTS_Raka_194/backend/products_list.php')
    .then(r => r.json())
    .then(products => {
      // Map product ID → {name, price}
      return products.reduce((acc, p) => {
        acc[p.id] = { 
          name: p.name, 
          price: p.price 
        };
        return acc;
      }, {});
    });
}
```

2. **Render cart items:**

```javascript
function render() {
  const cart = JSON.parse(localStorage.getItem('cart') || '[]');
  
  // Jika kosong
  if (cart.length === 0) {
    tampilkan "Keranjang Kosong" message
    return;
  }
  
  // Ambil detail produk
  const productInfo = await loadProductNames();
  
  // Hitung total
  let totalPrice = 0;
  const itemsHtml = cart.map(item => {
    const info = productInfo[item.product_id];
    const itemTotal = info.price * item.qty;
    totalPrice += itemTotal;
    
    return `
      <div class="cart-item">
        <div>
          <h6>${info.name}</h6>
          <small>Rp ${info.price} × ${item.qty} = Rp ${itemTotal}</small>
        </div>
        <button onclick="removeFromCart(${item.product_id})">✕</button>
      </div>
    `;
  });
  
  // Display dengan summary
  tampilkan itemsHtml + totalPrice
}
```

**Tampilan Cart:**

```
┌─────────────────────────────────────┐
│ ITEM LIST        │  SUMMARY        │
├──────────────────┼─────────────────┤
│ Pisang Lumer     │ Item: 3 produk  │
│ Rp 15.000 × 2    │ Qty: 4 item     │
│ = Rp 30.000      │ Total:          │
│ [✕]              │ Rp 85.000       │
│                  │                 │
│ Cireng           │ [✅ Checkout]   │
│ Rp 12.000 × 2    │ [🗑 Clear]      │
│ = Rp 24.000      │                 │
│ [✕]              │                 │
│                  │                 │
│ Enoki            │                 │
│ Rp 20.000 × 1    │                 │
│ = Rp 20.000      │                 │
│ [✕]              │                 │
└──────────────────┴─────────────────┘
```

═══════════════════════════════════════════════════════════════════════════════

## ✅ STEP 5: CHECKOUT

**User Klik Tombol "✅ Proses Checkout"**

```javascript
document.getElementById('checkout').addEventListener('click', () => {
  const cart = JSON.parse(localStorage.getItem('cart') || '[]');
  
  if (cart.length === 0) {
    alert('Keranjang masih kosong!');
    return;
  }
  
  // Kirim ke backend
  fetch('/UTS_Raka_194/backend/checkout.php', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ items: cart })
  })
    .then(r => r.json())
    .then(res => {
      if (res.ok) {
        alert('✅ Pesanan berhasil! ID Transaksi: ' + res.transaction_id);
        localStorage.removeItem('cart');  // Kosongkan cart
        render();                         // Update display
      } else {
        alert('❌ Gagal: ' + (res.msg || 'Coba lagi'));
      }
    });
});
```

**Backend Process (/backend/checkout.php):**

```
1. Terima JSON dari frontend:
   {
     "items": [
       {"product_id": 1, "qty": 2},
       {"product_id": 3, "qty": 1}
     ]
   }

2. Validasi input (items tidak kosong)

3. Ambil user_id dari session (atau default 1 untuk demo)

4. Panggil Transaction::checkout()
```

**Backend Transaction Process (/backend/classes/Transaction.php):**

```php
public function checkout($user_id, $items) {
  $this->conn->begin_transaction();
  
  try {
    // STEP 1: Validasi & hitung total
    $total = 0;
    foreach ($items as $item) {
      $product_id = (int)$item['product_id'];
      $qty = (int)$item['qty'];
      
      // Cek produk ada & stok cukup
      $stmt = $this->conn->prepare(
        "SELECT price, stock FROM products WHERE id = ?"
      );
      $stmt->bind_param('i', $product_id);
      $stmt->execute();
      $row = $stmt->get_result()->fetch_assoc();
      
      if (!$row) {
        throw new Exception('Produk tidak ditemukan');
      }
      if ($row['stock'] < $qty) {
        throw new Exception('Stok tidak cukup untuk ' . $product_id);
      }
      
      // Accumulate total
      $total += $row['price'] * $qty;
    }
    
    // STEP 2: Buat transaction record
    $insert = $this->conn->prepare(
      "INSERT INTO transactions (user_id, total) VALUES (?, ?)"
    );
    $insert->bind_param('id', $user_id, $total);
    $insert->execute();
    $transaction_id = $insert->insert_id;
    
    // STEP 3: Insert items & update stock
    foreach ($items as $item) {
      $product_id = (int)$item['product_id'];
      $qty = (int)$item['qty'];
      
      // Dapatkan price
      $stmt = $this->conn->prepare(
        "SELECT price FROM products WHERE id = ?"
      );
      $stmt->bind_param('i', $product_id);
      $stmt->execute();
      $price = $stmt->get_result()->fetch_assoc()['price'];
      
      // Update stock
      $update = $this->conn->prepare(
        "UPDATE products SET stock = stock - ? WHERE id = ?"
      );
      $update->bind_param('ii', $qty, $product_id);
      $update->execute();
      
      // Insert transaction item
      $insert_item = $this->conn->prepare(
        "INSERT INTO transaction_items (transaction_id, product_id, qty, price) 
         VALUES (?, ?, ?, ?)"
      );
      $insert_item->bind_param('iiid', $transaction_id, $product_id, $qty, $price);
      $insert_item->execute();
    }
    
    // STEP 4: Commit
    $this->conn->commit();
    
    return [
      'ok' => true,
      'transaction_id' => $transaction_id
    ];
  } catch (Exception $e) {
    // ROLLBACK jika ada error
    $this->conn->rollback();
    
    return [
      'ok' => false,
      'msg' => $e->getMessage()
    ];
  }
}
```

**Database Changes:**

```
TRANSACTIONS table:
INSERT INTO transactions (user_id, total)
VALUES (1, 74000)
→ ID: 1

TRANSACTION_ITEMS table:
INSERT INTO transaction_items (transaction_id, product_id, qty, price)
VALUES (1, 1, 2, 15000), (1, 3, 1, 12000)

PRODUCTS table:
UPDATE products SET stock = stock - 2 WHERE id = 1
UPDATE products SET stock = stock - 1 WHERE id = 3
```

═══════════════════════════════════════════════════════════════════════════════

## 🔄 DATA FLOW DIAGRAM

```
┌──────────────┐
│  index.html  │ (Homepage)
└──────┬───────┘
       │ User klik "Lihat Menu"
       ↓
┌──────────────────────────────────────┐
│      product.html (Menu Page)        │
├──────────────────────────────────────┤
│ fetch /backend/products_list.php     │
│ ↓ JSON response (16 items)           │
│ ↓ Display di grid                    │
│ ↓ User pilih kategori                │
│ ↓ Filter products                    │
│ ↓ User klik "Tambah ke Keranjang"    │
└──────┬───────────────────────────────┘
       │ addToCart(id) → localStorage
       ↓
┌──────────────────────────────────────┐
│      cart.html (Cart Page)           │
├──────────────────────────────────────┤
│ fetch /backend/products_list.php     │
│ ↓ Map product details                │
│ ↓ Ambil items dari localStorage      │
│ ↓ Hitung total & render items        │
│ ↓ User review order                  │
│ ↓ User klik "Proses Checkout"        │
└──────┬───────────────────────────────┘
       │ POST /backend/checkout.php
       │ Body: { items: [...] }
       ↓
┌──────────────────────────────────────┐
│    checkout.php (API Endpoint)       │
├──────────────────────────────────────┤
│ Validate items (not empty)           │
│ ↓ new Transaction($conn)             │
│ ↓ $transaction->checkout(...)        │
└──────┬───────────────────────────────┘
       │
       ↓
┌──────────────────────────────────────┐
│  Transaction::checkout() (Business)  │
├──────────────────────────────────────┤
│ BEGIN TRANSACTION                    │
│ → FOR EACH ITEM:                     │
│   • Check stock sudah cukup          │
│   • Hitung total                     │
│ → INSERT INTO transactions           │
│ → FOR EACH ITEM:                     │
│   • INSERT INTO transaction_items    │
│   • UPDATE products stock            │
│ → COMMIT                             │
└──────┬───────────────────────────────┘
       │
       ↓
┌──────────────────────────────────────┐
│    Response JSON                     │
├──────────────────────────────────────┤
│ {                                    │
│   "ok": true,                        │
│   "transaction_id": 1                │
│ }                                    │
└──────┬───────────────────────────────┘
       │
       ↓
┌──────────────────────────────────────┐
│   Frontend Success Handler           │
├──────────────────────────────────────┤
│ Show alert: "Pesanan berhasil!"     │
│ Clear localStorage cart              │
│ Render empty cart                    │
└──────────────────────────────────────┘
```

═══════════════════════════════════════════════════════════════════════════════

## 📊 DATABASE STATE CHANGES

**SEBELUM CHECKOUT:**

```sql
-- Products table (relevant items)
id | name           | stock | price
1  | Pisang Lumer   | 50    | 15000
3  | Cireng         | 60    | 12000
4  | Enoki          | 40    | 20000

-- Transactions: (empty)
-- Transaction_items: (empty)
```

**SESUDAH CHECKOUT (dengan cart: 2x Pisang Lumer, 1x Cireng):**

```sql
-- Products table (updated stock)
id | name           | stock | price
1  | Pisang Lumer   | 48    | 15000  ← 50 - 2
3  | Cireng         | 59    | 12000  ← 60 - 1
4  | Enoki          | 40    | 20000  ← unchanged

-- Transactions table (NEW)
id | user_id | total | created_at
1  | 1       | 42000 | 2025-11-12 10:30:00

-- Transaction_items table (NEW)
id | transaction_id | product_id | qty | price
1  | 1              | 1          | 2   | 15000
2  | 1              | 3          | 1   | 12000
```

═══════════════════════════════════════════════════════════════════════════════

## 🧪 TESTING CHECKLIST

✅ STEP 1: Homepage Load
- [ ] Akses http://localhost/UTS_Raka_194/frontend/index.html
- [ ] Halaman load tanpa error
- [ ] Cart count = 0
- [ ] Klik "Lihat Menu Lengkap" → ke product.html

✅ STEP 2: Product Listing
- [ ] Akses http://localhost/UTS_Raka_194/frontend/product.html
- [ ] Muncul 16 produk
- [ ] Filter kategori works
- [ ] Setiap produk ada tombol "Tambah ke Keranjang"

✅ STEP 3: Add to Cart
- [ ] Klik "Tambah ke Keranjang" untuk Pisang Lumer
- [ ] Button berubah "✅ Ditambahkan!" selama 1.5s
- [ ] Cart count navbar berubah jadi 1
- [ ] localStorage.cart ada: [{"product_id": 1, "qty": 1}]

✅ STEP 4: Add More Items
- [ ] Klik Pisang Lumer lagi
- [ ] localStorage.cart: [{"product_id": 1, "qty": 2}]
- [ ] Cart count = 2
- [ ] Klik Cireng
- [ ] localStorage.cart: [{"product_id": 1, "qty": 2}, {"product_id": 3, "qty": 1}]
- [ ] Cart count = 3

✅ STEP 5: View Cart
- [ ] Klik navbar "🛒 Keranjang"
- [ ] Cart page load dengan items
- [ ] Tampilkan:
  - Pisang Lumer × 2 = Rp 30.000
  - Cireng × 1 = Rp 12.000
  - Total: Rp 42.000
- [ ] Tombol "✕" untuk remove item works
- [ ] Tombol "🗑️ Kosongkan" works

✅ STEP 6: Checkout
- [ ] Klik "✅ Proses Checkout"
- [ ] Alert: "Pesanan berhasil! ID Transaksi: 1"
- [ ] Cart jadi kosong
- [ ] Stock berkurang di database:
  - Pisang Lumer: 50 → 48
  - Cireng: 60 → 59
- [ ] Transaksi tercatat di database

═══════════════════════════════════════════════════════════════════════════════

## 🚨 TROUBLESHOOTING

### ❌ Produk tidak muncul di product.html
**Solusi:**
- Check database import: database/menu_makanan.sql
- Buka phpMyAdmin → verify table products ada 16 items
- Check browser console untuk error
- Cek API: http://localhost/UTS_Raka_194/backend/products_list.php

### ❌ Cart tidak menyimpan item
**Solusi:**
- Buka DevTools → Application → LocalStorage
- Check browser support untuk localStorage
- Refresh halaman, lihat apakah cart persisten

### ❌ Checkout gagal
**Solusi:**
- Buka browser console → Network tab
- Cek response dari checkout.php
- Pastikan database connected
- Check transaction table di phpMyAdmin

### ❌ Stock tidak berkurang
**Solusi:**
- Verify Transaction class ada di backend/classes/
- Check products_id di cart match dengan database
- Cek transaction_items table setelah checkout

═══════════════════════════════════════════════════════════════════════════════

## 📝 SUMMARY

```
Workflow Lengkap:

1. Homepage           → User lihat preview menu
2. Product Page       → User pilih dari 16 items
3. Add to Cart        → Items disimpan di localStorage
4. Cart Page          → User review order & hitung total
5. Checkout           → Backend process transaksi
6. Success            → Cart kosong, stock berkurang

Total Steps: 6
Files Involved: 6 (index.html, product.html, cart.html, main.js, checkout.php, Transaction.php)
API Calls: 2 (products_list.php, checkout.php)
Database Tables: 4 (products, categories, transactions, transaction_items)
```

**Status: COMPLETE & READY TO USE ✅**

Sekarang aplikasi Anda siap untuk:
✅ Memilih menu
✅ Menambah ke keranjang
✅ Review order
✅ Checkout & process transaksi
✅ Update stock otomatis

Happy shopping! 🍌🛒✅
