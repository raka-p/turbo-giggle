<?php
/**
 * Database Configuration
 * File konfigurasi untuk koneksi ke database MySQL
 */

// Database credentials
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'uts_makanan');

// Optional: Error reporting (comment out for production)
error_reporting(E_ALL);
ini_set('display_errors', 1);

/**
 * IMPORTANT: Change password ASAP if deployed to production!
 * Use strong passwords and store them securely.
 */
?>