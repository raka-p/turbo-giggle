<?php
require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

// Check request method
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
  echo json_encode(['ok' => false, 'msg' => 'Method not allowed']);
  exit;
}

// Get and validate input
$nim = trim($_POST['nim'] ?? '');
$username = trim($_POST['username'] ?? '');
$password = $_POST['password'] ?? '';
$name = trim($_POST['name'] ?? '');

if (!$nim || !$username || !$password || !$name) {
  echo json_encode(['ok' => false, 'msg' => 'Field required']);
  exit;
}

// Perform registration
$user = new User($conn);
$result = $user->register($nim, $username, $password, $name);

echo json_encode($result);
?>