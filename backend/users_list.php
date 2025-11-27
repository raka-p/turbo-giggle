<?php
require_once __DIR__.'/init.php';
header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
  echo json_encode(['ok'=>false,'msg'=>'GET only']);
  exit;
}
$db = Database::getInstance();
$res = $db->query('SELECT id, nim, username, name, role FROM users');
$users = [];
while ($row = $res->fetch_assoc()) {
  $users[] = $row;
}
echo json_encode(['ok'=>true,'users'=>$users]);
