-- ========================================================
-- DATABASE SETUP: uts_makanan
-- 16 Menu Items + Complete Schema
-- ========================================================

CREATE DATABASE IF NOT EXISTS `uts_makanan`;
USE `uts_makanan`;

-- ========================================================
-- TABLE: users
-- ========================================================
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nim` VARCHAR(20) UNIQUE,
  `username` VARCHAR(50) UNIQUE,
  `password` VARCHAR(255),
  `name` VARCHAR(100),
  `role` ENUM('customer','admin') DEFAULT 'customer',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- TABLE: categories
-- ========================================================
CREATE TABLE IF NOT EXISTS `categories` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(100),
  `description` TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- TABLE: products
-- ========================================================
CREATE TABLE IF NOT EXISTS `products` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `category_id` INT,
  `code` VARCHAR(50),
  `name` VARCHAR(150),
  `price` DECIMAL(13,2),
  `stock` INT,
  `description` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`category_id`) REFERENCES `categories`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- TABLE: transactions
-- ========================================================
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT,
  `total` DECIMAL(13,2),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- TABLE: transaction_items
-- ========================================================
CREATE TABLE IF NOT EXISTS `transaction_items` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `transaction_id` INT,
  `product_id` INT,
  `qty` INT,
  `price` DECIMAL(13,2),
  FOREIGN KEY (`transaction_id`) REFERENCES `transactions`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- INSERT: Categories (4 items)
-- ========================================================
DELETE FROM `categories`;
INSERT INTO `categories` (`id`, `name`, `description`) VALUES
(1, '🥜 Makanan Ringan', 'Camilan ringan dan gurih'),
(2, '🍖 Gorengan', 'Berbagai jenis gorengan crispy'),
(3, '🧃 Minuman', 'Minuman segar dan dingin'),
(4, '📦 Paket Hemat', 'Paket bundle hemat');

-- ========================================================
-- INSERT: Users (2 items)
-- ========================================================
DELETE FROM `users`;
INSERT INTO `users` (`id`, `nim`, `username`, `password`, `name`, `role`) VALUES
(1, '194', 'admin', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Admin User', 'admin'),
(2, '001', 'user1', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'User Test', 'customer');

-- ========================================================
-- INSERT: Products (16 items)
-- ========================================================
DELETE FROM `products`;
INSERT INTO `products` (`category_id`, `code`, `name`, `price`, `stock`, `description`) VALUES

-- Kategori 1: Makanan Ringan (4 items)
(1, 'MR001', 'Pisang Lumer', 15000.00, 50, 'Pisang goreng mentega lumer'),
(1, 'MR002', 'Banana Boom', 18000.00, 45, 'Pisang coklat keju mozzarella'),
(1, 'MR003', 'Cireng', 12000.00, 60, 'Aci goreng tepung tapioka bumbu gurih'),
(1, 'MR004', 'Enoki', 20000.00, 40, 'Jamur enoki goreng tepung renyah'),

-- Kategori 2: Gorengan (4 items)
(2, 'GR001', 'Tahu Goreng', 8000.00, 75, 'Tahu goreng putih kecap manis'),
(2, 'GR002', 'Tempe Goreng', 7000.00, 80, 'Tempe goreng polos sambal'),
(2, 'GR003', 'Udang Goreng', 25000.00, 30, 'Udang besar goreng tepung crispy'),
(2, 'GR004', 'Ayam Goreng', 22000.00, 35, 'Daging ayam fillet goreng crispy'),

-- Kategori 3: Minuman (4 items)
(3, 'MN001', 'Es Teh Manis', 8000.00, 100, 'Teh tarik segar dingin es batu'),
(3, 'MN002', 'Es Jeruk', 10000.00, 95, 'Jus jeruk murni es batu segar'),
(3, 'MN003', 'Jus Mangga', 12000.00, 85, 'Jus mangga segar air gula'),
(3, 'MN004', 'Kopi Susu Dingin', 15000.00, 70, 'Kopi premium susu condensed'),

-- Kategori 4: Paket Hemat (4 items)
(4, 'PK001', 'Paket Mahasiswa', 50000.00, 20, 'Paket 2 Makanan 2 Minuman'),
(4, 'PK002', 'Paket Keluarga', 120000.00, 15, 'Paket 4 Makanan 4 Minuman'),
(4, 'PK003', 'Paket Rombongan', 250000.00, 10, 'Paket 10 Makanan 10 Minuman'),
(4, 'PK004', 'Paket Special', 85000.00, 25, 'Paket 3 Makanan 3 Minuman');

-- ========================================================
-- DONE! All tables created with data.
-- ========================================================
