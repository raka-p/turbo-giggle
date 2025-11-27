<?php
require_once __DIR__.'/init.php';
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
  echo json_encode(['ok'=>false,'msg'=>'POST only']);
  exit;
}
$data = json_decode(file_get_contents('php://input'), true);
$id = isset($data['id']) ? intval($data['id']) : 0;
if ($id < 1) {
  echo json_encode(['ok'=>false,'msg'=>'ID tidak valid']);
  exit;
}
$db = Database::getInstance();
$stmt = $db->prepare('DELETE FROM users WHERE id = ? AND role = "customer"');
$stmt->bind_param('i', $id);
if ($stmt->execute()) {
  echo json_encode(['ok'=>true]);
} else {
  echo json_encode(['ok'=>false,'msg'=>'Gagal hapus akun']);
}
