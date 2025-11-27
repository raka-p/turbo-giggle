<?php
require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

$result = $conn->query("SELECT * FROM categories ORDER BY id");
$categories = [];

while ($row = $result->fetch_assoc()) {
  $categories[] = $row;
}

echo json_encode($categories);
?>