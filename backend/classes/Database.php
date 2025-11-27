<?php
class Database {
  private $conn;

  public function __construct() {
    require_once __DIR__ . '/../config.php';

    $this->conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);

    if ($this->conn->connect_error) {
      die('Database connection error: ' . $this->conn->connect_error);
    }

    $this->conn->set_charset('utf8mb4');
  }

  public function getConn() {
    return $this->conn;
  }
}
?>