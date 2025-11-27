<?php
require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

// Get JSON input
$data = json_decode(file_get_contents('php://input'), true);
$items = $data['items'] ?? [];

// Validate input
if (empty($items)) {
  echo json_encode([
    'ok' => false,
    'msg' => 'Keranjang kosong'
  ]);
  exit;
}

// Use dummy user ID if not logged in (for demo purposes)
$user_id = isset($_SESSION['user']) ? (int)$_SESSION['user']['id'] : 1;

// Try to process checkout
try {
  $transaction = new Transaction($conn);
  $result = $transaction->checkout($user_id, $items);
  echo json_encode($result);
} catch (Exception $e) {
  echo json_encode([
    'ok' => false,
    'msg' => $e->getMessage()
  ]);
}
?>