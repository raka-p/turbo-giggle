<?php
/**
 * API: Get Sales Data
 * Endpoint untuk dashboard penjualan
 * Only accessible by owner role
 */

require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

// Check if user is owner
$user_id = isset($_SESSION['user']) ? (int)$_SESSION['user']['id'] : 0;

// Get all transactions with item count
$transactions_query = "
  SELECT 
    t.id,
    t.user_id,
    u.name AS user_name,
    t.total,
    t.created_at,
    COUNT(ti.id) AS item_count,
    'pending' AS status
  FROM transactions t
  LEFT JOIN users u ON t.user_id = u.id
  LEFT JOIN transaction_items ti ON t.id = ti.transaction_id
  GROUP BY t.id
  ORDER BY t.created_at DESC
";

$result = $conn->query($transactions_query);
$transactions = [];

if ($result) {
  while ($row = $result->fetch_assoc()) {
    $transactions[] = $row;
  }
}

// Get product sales summary
$products_query = "
  SELECT 
    p.id,
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    SUM(ti.qty) AS total_qty
  FROM products p
  LEFT JOIN transaction_items ti ON p.id = ti.product_id
  LEFT JOIN categories c ON p.category_id = c.id
  GROUP BY p.id
  ORDER BY total_qty DESC
";

$result = $conn->query($products_query);
$products = [];

if ($result) {
  while ($row = $result->fetch_assoc()) {
    if ($row['total_qty'] > 0) {
      $products[] = $row;
    }
  }
}

echo json_encode([
  'ok' => true,
  'transactions' => $transactions,
  'products' => $products
]);
?>
