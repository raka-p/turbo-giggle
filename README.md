# 🍌 Toko Makanan Ringan Online

Aplikasi e-commerce untuk toko makanan ringan yang dibangun dengan PHP dan MySQL.

## 📋 Daftar Menu

### 🥜 Makanan Ringan (Kategori 1)
- **Pisang Lumer** (Rp 15.000) - Pisang yang digoreng dengan tepung tipis hingga meleleh
- **Banana Boom** (Rp 18.000) - Pisang berlapis coklat dan keju
- **Cireng** (Rp 12.000) - Cireng (Aci Rebus Goreng) - gurih dan lembut
- **Enoki** (Rp 20.000) - Jamur Enoki yang digoreng crispy

### 🍖 Gorengan (Kategori 2)
- **Pisang Lumer Premium** (Rp 20.000) - Dengan topping meses dan coklat
- **Cireng Pedas** (Rp 15.000) - Cireng dengan tingkat kepedasan
- **Enoki Spicy** (Rp 25.000) - Jamur enoki dengan bumbu spicy
- **Banana Boom Crispy** (Rp 22.000) - Dengan tingkat kerenyahan maksimal

### 🧃 Minuman (Kategori 3)
- **Es Teh Manis** (Rp 8.000) - Es teh manis tradisional
- **Jus Pisang** (Rp 12.000) - Jus pisang segar tanpa pengawet
- **Smoothie Enoki** (Rp 15.000) - Smoothie unik dengan rasa menyegarkan
- **Es Jeruk Hangat** (Rp 7.000) - Es jeruk segar

### 📦 Paket Hemat (Kategori 4)
- **Paket Berdua** (Rp 50.000) - Pisang Lumer + Enoki + Minuman 2 gelas
- **Paket Keluarga** (Rp 120.000) - Paket lengkap 4+ item + minuman 4 gelas
- **Paket Hemat Makanan** (Rp 40.000) - Pisang Lumer + Cireng + Enoki
- **Paket Kombinasi Gorengan** (Rp 65.000) - Premium + Pedas + Spicy

## 🗂️ Struktur Folder

```
UTS_Raka_194/
├── backend/
│   ├── auth_login.php          # Login user
│   ├── auth_logout.php         # Logout user
│   ├── auth_register.php       # Register user baru
│   ├── categories_list.php     # Get daftar kategori
│   ├── checkout.php            # Proses checkout
│   ├── config.php              # Konfigurasi database
│   ├── init.php                # Inisialisasi aplikasi
│   ├── products_add.php        # Tambah produk (admin)
│   ├── products_delete.php     # Hapus produk (admin)
│   ├── products_edit.php       # Edit produk (admin)
│   ├── products_list.php       # Get daftar produk
│   └── classes/
│       ├── Database.php        # Database connection class
│       ├── Product.php         # Product model
│       ├── Transaction.php     # Transaction model
│       └── User.php            # User model
│
├── frontend/
│   ├── index.html              # Halaman home
│   ├── product.html            # Halaman produk
│   ├── cart.html               # Halaman keranjang
│   ├── login.html              # Halaman login
│   ├── register.html           # Halaman register
│   ├── admin_dashboard.html    # Dashboard admin
│   └── assets/
│       ├── css/
│       │   └── style.css       # Stylesheet
│       └── js/
│           └── main.js         # JavaScript functions
│
└── database/
    ├── uts_simple.sql          # Database setup (lama)
    └── menu_makanan.sql        # Database setup (baru - recommended)
```

## 🚀 Cara Menjalankan

### 1. Setup Database
- Buka phpMyAdmin (http://localhost/phpmyadmin)
- Import file `database/menu_makanan.sql`
- Database akan otomatis dibuat dengan nama `uts_toko_elektronik_simple`

### 2. Update Konfigurasi
- Edit `backend/config.php` jika perlu sesuaikan database credentials

### 3. Akses Aplikasi
- **Frontend**: http://localhost/UTS_Raka_194/frontend/
- **Admin Dashboard**: http://localhost/UTS_Raka_194/frontend/admin_dashboard.html

### 4. Login Admin
- Username: `admin`
- Password: `replace_me` (ubah di database sesuai dengan hash yang Anda generate)

## 📱 Fitur

### Customer
- ✅ Melihat daftar produk dengan kategori
- ✅ Filter produk berdasarkan kategori
- ✅ Tambah produk ke keranjang
- ✅ Lihat ringkasan keranjang
- ✅ Checkout pesanan
- ✅ Register dan Login

### Admin
- ✅ Melihat semua produk
- ✅ Tambah produk baru
- ✅ Edit produk (belum fully implemented)
- ✅ Hapus produk
- ✅ Manajemen kategori

## 🛠️ Teknologi

- **Backend**: PHP 7.4+
- **Database**: MySQL
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Framework CSS**: Bootstrap 5.3.0
- **Storage**: LocalStorage (client-side cart)

## 📊 Database Schema

### Users Table
```sql
- id (INT, PRIMARY KEY)
- nim (VARCHAR, UNIQUE)
- username (VARCHAR, UNIQUE)
- password (VARCHAR)
- name (VARCHAR)
- role (ENUM: 'customer', 'admin')
- created_at (TIMESTAMP)
```

### Categories Table
```sql
- id (INT, PRIMARY KEY)
- name (VARCHAR)
- description (TEXT)
```

### Products Table
```sql
- id (INT, PRIMARY KEY)
- category_id (INT, FOREIGN KEY)
- code (VARCHAR)
- name (VARCHAR)
- price (DECIMAL)
- stock (INT)
- description (TEXT)
- created_at (TIMESTAMP)
```

### Transactions Table
```sql
- id (INT, PRIMARY KEY)
- user_id (INT, FOREIGN KEY)
- total (DECIMAL)
- created_at (TIMESTAMP)
```

### Transaction_Items Table
```sql
- id (INT, PRIMARY KEY)
- transaction_id (INT, FOREIGN KEY)
- product_id (INT, FOREIGN KEY)
- qty (INT)
- price (DECIMAL)
```

## 🔐 Keamanan

- ✅ Password hashing dengan BCRYPT
- ✅ Prepared statements untuk mencegah SQL injection
- ✅ Session management untuk authentication
- ✅ Role-based access control (RBAC)
- ⚠️ HTTPS/SSL (recommended untuk production)

## 📝 API Endpoints

### Public
- `GET /backend/products_list.php` - List semua produk
- `GET /backend/categories_list.php` - List semua kategori

### Authentication
- `POST /backend/auth_register.php` - Register user baru
- `POST /backend/auth_login.php` - Login
- `POST /backend/auth_logout.php` - Logout

### Admin Only
- `POST /backend/products_add.php` - Tambah produk
- `POST /backend/products_edit.php` - Edit produk
- `POST /backend/products_delete.php` - Hapus produk

### Checkout
- `POST /backend/checkout.php` - Proses checkout

## 🐛 Known Issues

- Edit produk belum sepenuhnya terimplementasi di database
- Belum ada validation untuk input user yang kompleks
- Belum ada email notification untuk transaksi

## 🔮 Future Improvements

- [ ] Payment gateway integration
- [ ] Order tracking
- [ ] Email notifications
- [ ] Product images/media
- [ ] User profile & history
- [ ] Reviews & ratings
- [ ] Admin analytics dashboard
- [ ] Mobile app version

## 📄 Lisensi

Aplikasi ini dibuat untuk keperluan UTS. Silakan gunakan dan modifikasi sesuai kebutuhan.

## 👤 Author

**Raka** - UTS Project 2025

---

**Selamat menikmati! 🍌🤤**
