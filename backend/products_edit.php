<?php
require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

// Check admin authorization
if (!isset($_SESSION['user']) || $_SESSION['user']['role'] !== 'admin') {
  echo json_encode(['ok' => false, 'msg' => 'Akses ditolak']);
  exit;
}

// Check request method
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
  echo json_encode(['ok' => false, 'msg' => 'Method not allowed']);
  exit;
}

// Get form data
$id = (int)($_POST['id'] ?? 0);
$category_id = (int)($_POST['category_id'] ?? 0);
$code = $_POST['code'] ?? '';
$name = $_POST['name'] ?? '';
$price = (float)($_POST['price'] ?? 0);
$stock = (int)($_POST['stock'] ?? 0);
$description = $_POST['description'] ?? '';

// Update product
$product = new Product($conn);
$ok = $product->edit($id, $category_id, $code, $name, $price, $stock, $description);

echo json_encode(['ok' => $ok]);
?>