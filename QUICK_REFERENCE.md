🍌 QUICK REFERENCE GUIDE
========================

## 📱 AKSES APLIKASI

| Halaman | URL |
|---------|-----|
| Home | http://localhost/UTS_Raka_194/frontend/index.html |
| Menu/Produk | http://localhost/UTS_Raka_194/frontend/product.html |
| Keranjang | http://localhost/UTS_Raka_194/frontend/cart.html |
| Login | http://localhost/UTS_Raka_194/frontend/login.html |
| Register | http://localhost/UTS_Raka_194/frontend/register.html |
| Admin Dashboard | http://localhost/UTS_Raka_194/frontend/admin_dashboard.html |
| API Testing | http://localhost/UTS_Raka_194/frontend/api_testing.html |

---

## 🔑 CREDENTIALS

**Admin Account:**
- Username: `admin`
- NIM: `1940001`
- Password: (lihat di database, default hashed)

**Test Customer Account:**
(Buat sendiri via register page)

---

## 🛒 MENU & HARGA RINGKAS

| Menu | Kategori | Harga |
|------|----------|-------|
| 🍌 Pisang Lumer | Makanan Ringan | Rp 15.000 |
| 🍌 Banana Boom | Makanan Ringan | Rp 18.000 |
| 🥒 Cireng | Makanan Ringan | Rp 12.000 |
| 🍄 Enoki | Makanan Ringan | Rp 20.000 |
| 🍌 Pisang Lumer Premium | Gorengan | Rp 20.000 |
| 🥒 Cireng Pedas | Gorengan | Rp 15.000 |
| 🍄 Enoki Spicy | Gorengan | Rp 25.000 |
| 🍌 Banana Boom Crispy | Gorengan | Rp 22.000 |
| 🧃 Es Teh Manis | Minuman | Rp 8.000 |
| 🧃 Jus Pisang | Minuman | Rp 12.000 |
| 🧃 Smoothie Enoki | Minuman | Rp 15.000 |
| 🧃 Es Jeruk Hangat | Minuman | Rp 7.000 |
| 📦 Paket Berdua | Paket Hemat | Rp 50.000 |
| 📦 Paket Keluarga | Paket Hemat | Rp 120.000 |
| 📦 Paket Hemat Makanan | Paket Hemat | Rp 40.000 |
| 📦 Paket Kombinasi Gorengan | Paket Hemat | Rp 65.000 |

---

## 📂 FILE PENTING

```
backend/
  ├── config.php              ← Database configuration
  ├── init.php                ← Initialization & autoload
  ├── products_list.php       ← GET all products
  ├── categories_list.php     ← GET all categories
  ├── products_add.php        ← POST add product (admin)
  ├── products_delete.php     ← POST delete product (admin)
  ├── checkout.php            ← POST checkout
  ├── auth_login.php          ← POST login
  ├── auth_register.php       ← POST register
  └── classes/
      ├── Database.php        ← Database connection
      ├── Product.php         ← Product model
      ├── User.php            ← User model
      └── Transaction.php     ← Transaction model

frontend/
  ├── index.html              ← Homepage
  ├── product.html            ← Product listing
  ├── cart.html               ← Shopping cart
  ├── admin_dashboard.html    ← Admin panel
  ├── api_testing.html        ← API testing tool
  └── assets/
      ├── css/style.css       ← Stylesheet
      └── js/main.js          ← Cart functions

database/
  ├── uts_simple.sql          ← Original (lama)
  └── menu_makanan.sql        ← Updated (recommended)
```

---

## 🚀 SETUP CEPAT

```bash
# 1. Import database di phpMyAdmin
   File: database/menu_makanan.sql

# 2. Akses aplikasi
   http://localhost/UTS_Raka_194/frontend/

# 3. Lihat menu
   http://localhost/UTS_Raka_194/frontend/product.html

# 4. (Optional) Admin dashboard
   http://localhost/UTS_Raka_194/frontend/admin_dashboard.html
```

---

## 🔌 API ENDPOINTS

### Public Endpoints
- `GET /backend/products_list.php` → JSON array produk
- `GET /backend/categories_list.php` → JSON array kategori

### Auth Endpoints
- `POST /backend/auth_register.php` → Register user
- `POST /backend/auth_login.php` → Login user
- `POST /backend/auth_logout.php` → Logout user

### Admin Endpoints
- `POST /backend/products_add.php` → Tambah produk
- `POST /backend/products_edit.php` → Edit produk
- `POST /backend/products_delete.php` → Hapus produk

### Checkout
- `POST /backend/checkout.php` → Proses transaksi

---

## 💻 JAVASCRIPT FUNCTIONS

```javascript
// Cart functions di main.js
getCart()                    // Get cart array
saveCart(cart)              // Save cart to localStorage
addToCart(productId)        // Add product to cart
removeFromCart(productId)   // Remove product from cart
updateCount()               // Update cart count display
calculateTotal()            // Calculate total price
clearCart()                 // Clear entire cart
```

---

## 🐛 COMMON ISSUES & SOLUTIONS

| Issue | Solution |
|-------|----------|
| Database connection error | Check config.php credentials |
| Products not showing | Import database: menu_makanan.sql |
| Cart not saving | Enable localStorage in browser |
| Admin can't add product | Login as admin first |
| API returns 404 | Check URL path, should be /UTS_Raka_194/ |
| File not found | Check htdocs folder structure |

---

## 📊 DATABASE SCHEMA

### Categories Table
- id (INT, PK)
- name (VARCHAR)
- description (TEXT)

### Products Table
- id (INT, PK)
- category_id (INT, FK)
- code (VARCHAR)
- name (VARCHAR)
- price (DECIMAL)
- stock (INT)
- description (TEXT)

### Users Table
- id (INT, PK)
- nim (VARCHAR, UNIQUE)
- username (VARCHAR, UNIQUE)
- password (VARCHAR, hashed)
- name (VARCHAR)
- role (ENUM: 'customer', 'admin')

### Transactions Table
- id (INT, PK)
- user_id (INT, FK)
- total (DECIMAL)
- created_at (TIMESTAMP)

### Transaction_Items Table
- id (INT, PK)
- transaction_id (INT, FK)
- product_id (INT, FK)
- qty (INT)
- price (DECIMAL)

---

## 🛠️ DEVELOPMENT TIPS

1. **Testing API:**
   - Gunakan file frontend/api_testing.html
   - Atau gunakan Postman/Insomnia

2. **Debugging:**
   - Buka DevTools (F12)
   - Cek Console untuk JavaScript errors
   - Cek Network tab untuk API requests
   - Cek Application > LocalStorage untuk cart data

3. **Modifying Database:**
   - Backup database sebelum modifying
   - Use phpMyAdmin untuk quick changes
   - Update menu_makanan.sql jika ada perubahan permanen

4. **Adding New Features:**
   - Follow existing folder structure
   - Add API endpoint di backend
   - Add UI di frontend
   - Update documentation

---

## 📝 DOKUMENTASI LENGKAP

Untuk info lebih detail, baca:
- `README.md` - Dokumentasi lengkap
- `SETUP.txt` - Setup instructions
- `CHANGELOG.md` - Changelog & improvements

---

## 🎯 CHECKLIST BEFORE SUBMISSION

- [ ] Database imported successfully
- [ ] All pages loading without error
- [ ] Products showing in product.html
- [ ] Can add product to cart
- [ ] Checkout works
- [ ] Admin can login & add products
- [ ] Responsive on mobile
- [ ] No console errors
- [ ] All files properly formatted
- [ ] Documentation complete

---

**Last Updated:** November 12, 2025
**Version:** 1.0
**Status:** Production Ready ✅
