<?php
session_start();

require_once __DIR__ . '/classes/Database.php';

$db = new Database();
$conn = $db->getConn();

// Autoload classes
spl_autoload_register(function($className) {
  $path = __DIR__ . '/classes/' . $className . '.php';
  if (file_exists($path)) {
    require_once $path;
  }
});
?>