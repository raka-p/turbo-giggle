CREATE DATABASE IF NOT EXISTS uts_toko_elektronik_simple; USE uts_toko_elektronik_simple;
CREATE TABLE IF NOT EXISTS users (id INT AUTO_INCREMENT PRIMARY KEY, nim VARCHAR(20) UNIQUE, username VARCHAR(50) UNIQUE, password VARCHAR(255), name VARCHAR(100), role ENUM('customer','admin') DEFAULT 'customer', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS categories (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), description TEXT);
CREATE TABLE IF NOT EXISTS products (id INT AUTO_INCREMENT PRIMARY KEY, category_id INT, code VARCHAR(50), name VARCHAR(150), price DECIMAL(13,2), stock INT, description TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS transactions (id INT AUTO_INCREMENT PRIMARY KEY, user_id INT, total DECIMAL(13,2), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS transaction_items (id INT AUTO_INCREMENT PRIMARY KEY, transaction_id INT, product_id INT, qty INT, price DECIMAL(13,2), FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE, FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE);
-- Insert Categories
INSERT INTO categories (name, description) VALUES 
  ('Makanan Ringan', 'Kumpulan makanan ringan dan camilan terbaik'),
  ('Gorengan', 'Berbagai jenis gorengan krispi'),
  ('Minuman', 'Minuman segar dan lezat'),
  ('Paket Hemat', 'Paket bundling dengan harga spesial');

-- Insert Admin User
INSERT INTO users (nim, username, password, name, role) VALUES 
  ('1940001', 'admin', '$2y$10$YourHashedPasswordHere', 'Admin', 'admin');

-- Insert Menu Products
INSERT INTO products (category_id, code, name, price, stock, description) VALUES 
  -- Makanan Ringan
  (1, 'MK001', 'Pisang Lumer', 15000, 50, 'Pisang yang digoreng dengan tepung tipis hingga meleleh, renyah di luar empuk di dalam'),
  (1, 'MK002', 'Banana Boom', 18000, 45, 'Pisang berlapis coklat dan keju, dijamin lumer di mulut'),
  (1, 'MK003', 'Cireng', 12000, 60, 'Cireng (Aci Rebus Goreng) - gurih, lembut, dan nikmat'),
  (1, 'MK004', 'Enoki', 20000, 40, 'Jamur Enoki yang digoreng crispy, tekstur renyah sempurna'),
  
  -- Gorengan (kategori 2)
  (2, 'GRG001', 'Pisang Lumer Premium', 20000, 30, 'Pisang lumer dengan topping meses dan coklat'),
  (2, 'GRG002', 'Cireng Pedas', 15000, 35, 'Cireng dengan tingkat kepedasan yang bisa disesuaikan'),
  (2, 'GRG003', 'Enoki Spicy', 25000, 25, 'Jamur enoki dengan bumbu spicy yang menggugah selera'),
  
  -- Minuman (kategori 3)
  (3, 'MIN001', 'Es Teh Manis', 8000, 100, 'Es teh manis tradisional yang menyegarkan'),
  (3, 'MIN002', 'Jus Pisang', 12000, 50, 'Jus pisang segar tanpa pengawet'),
  (3, 'MIN003', 'Smoothie Enoki', 15000, 40, 'Smoothie unik dengan rasa yang menyegarkan'),
  
  -- Paket Hemat (kategori 4)
  (4, 'PKT001', 'Paket Berdua', 50000, 20, 'Pisang Lumer + Enoki + Minuman 2 gelas'),
  (4, 'PKT002', 'Paket Keluarga', 120000, 15, 'Pisang Lumer + Banana Boom + Cireng + Enoki + Minuman 4 gelas'),
  (4, 'PKT003', 'Paket Hemat Makanan', 40000, 25, 'Pisang Lumer + Cireng + Enoki');
