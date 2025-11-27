<?php
require_once __DIR__ . '/init.php';

header('Content-Type: application/json');

// Check request method
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
  echo json_encode(['ok' => false, 'msg' => 'Method not allowed']);
  exit;
}

// Get and validate input
$username = trim($_POST['username'] ?? '');
$password = $_POST['password'] ?? '';

if (!$username || !$password) {
  echo json_encode(['ok' => false, 'msg' => 'Field required']);
  exit;
}

// Perform login
$user = new User($conn);
$result = $user->login($username, $password);

echo json_encode($result);
?>