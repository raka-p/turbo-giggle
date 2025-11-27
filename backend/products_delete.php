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

// Get product ID
$id = (int)($_POST['id'] ?? 0);

// Delete product
$product = new Product($conn);
$ok = $product->delete($id);

echo json_encode(['ok' => $ok]);
?>