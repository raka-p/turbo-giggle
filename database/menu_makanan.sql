-- ========================================================
-- DATABASE: uts_makanan
-- CONTENT: Schema + 16 Menu Items Lengkap
-- ========================================================

CREATE DATABASE IF NOT EXISTS `uts_makanan` DEFAULT CHARACTER SET utf8mb4;
USE `uts_makanan`;

-- ========================================================
-- TABLE: users
-- ========================================================
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nim` varchar(20) NOT NULL UNIQUE,
  `username` varchar(50) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('admin','customer') DEFAULT 'customer',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert test user
INSERT INTO `users` (`id`, `nim`, `username`, `password`, `name`, `role`) VALUES
(1, '194', 'admin', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Admin User', 'admin'),
(2, '001', 'user1', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'User Test', 'customer');

-- ========================================================
-- TABLE: categories
-- ========================================================
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert categories
INSERT INTO `categories` (`id`, `name`, `description`) VALUES
(1, '🥜 Makanan Ringan', 'Camilan ringan dan gurih'),
(2, '🍖 Gorengan', 'Berbagai jenis gorengan crispy'),
(3, '🧃 Minuman', 'Minuman segar dan dingin'),
(4, '📦 Paket Hemat', 'Paket bundle hemat');

-- ========================================================
-- TABLE: products
-- ========================================================
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `code` varchar(20) NOT NULL UNIQUE,
  `name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int DEFAULT 50,
  `description` text,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert 16 products
INSERT INTO `products` (`category_id`, `code`, `name`, `price`, `stock`, `description`) VALUES
(1, 'PRD001', 'Pisang Lumer', 15000.00, 50, 'Pisang goreng mentega lumer, nikmat di lidah'),
(1, 'PRD002', 'Banana Boom', 18000.00, 45, 'Pisang dengan topping coklat dan keju mozzarella'),
(1, 'PRD003', 'Cireng', 12000.00, 60, 'Aci goreng tepung tapioka dengan bumbu gurih'),
(1, 'PRD004', 'Enoki', 20000.00, 40, 'Jamur enoki goreng dengan tepung renyah'),
(2, 'PRD005', 'Tahu Goreng', 8000.00, 75, 'Tahu goreng putih dengan kecap manis'),
(2, 'PRD006', 'Tempe Goreng', 7000.00, 80, 'Tempe goreng polos dengan sambal'),
(2, 'PRD007', 'Udang Goreng', 25000.00, 30, 'Udang besar goreng tepung renyah'),
(2, 'PRD008', 'Ayam Goreng', 22000.00, 35, 'Daging ayam fillet goreng crispy'),
(3, 'PRD009', 'Es Teh Manis', 8000.00, 100, 'Teh tarik segar dingin dengan es batu'),
(3, 'PRD010', 'Es Jeruk', 10000.00, 95, 'Jus jeruk murni dengan es batu segar'),
(3, 'PRD011', 'Jus Mangga', 12000.00, 85, 'Jus mangga segar tanpa air gula'),
(3, 'PRD012', 'Kopi Susu Dingin', 15000.00, 70, 'Kopi premium dengan susu condensed'),
(4, 'PRD013', 'Paket Mahasiswa', 50000.00, 20, 'Paket: 2 Makanan + 2 Minuman'),
(4, 'PRD014', 'Paket Keluarga', 120000.00, 15, 'Paket: 4 Makanan + 4 Minuman'),
(4, 'PRD015', 'Paket Rombongan', 250000.00, 10, 'Paket: 10 Makanan + 10 Minuman'),
(4, 'PRD016', 'Paket Special', 85000.00, 25, 'Paket: 3 Makanan Pilihan + 3 Minuman');

-- ========================================================
-- TABLE: transactions
-- ========================================================
CREATE TABLE `transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================================
-- TABLE: transaction_items
-- ========================================================
CREATE TABLE `transaction_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` int NOT NULL,
  `product_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) GENERATED ALWAYS AS (qty * price) STORED,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================================
-- DONE!
-- ========================================================
