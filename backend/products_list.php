<?php
require_once __DIR__ . '/init.php';

$product = new Product($conn);

header('Content-Type: application/json');
echo json_encode($product->all());
?>