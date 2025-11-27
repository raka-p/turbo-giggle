<?php
/**
 * User Class
 * Handles user registration and login
 * 
 * @suppress PhanUndeclaredVariable
 */
class User {
  private $conn;

  public function __construct($db) {
    $this->conn = $db;
  }

  /**
   * Register a new user
   */
  public function register($nim, $username, $password, $name) {
    // Check if user already exists
    $sql = "SELECT id FROM users WHERE username = ? OR nim = ?";
    $stmt = $this->conn->prepare($sql);
    $stmt->bind_param('ss', $username, $nim);
    $stmt->execute();
    $stmt->store_result();

    if ($stmt->num_rows > 0) {
      $stmt->close();
      return ['ok' => false, 'msg' => 'NIM atau username sudah ada'];
    }
    $stmt->close();

    // Hash password and insert new user
    $hash = password_hash($password, PASSWORD_BCRYPT);
    $insert = $this->conn->prepare(
      "INSERT INTO users (nim, username, password, name) VALUES (?, ?, ?, ?)"
    );
    $insert->bind_param('ssss', $nim, $username, $hash, $name);

    if ($insert->execute()) {
      return ['ok' => true];
    }

    return ['ok' => false, 'msg' => $this->conn->error];
  }

  /**
   * Login user
   */
  public function login($username, $password) {
    $stmt = $this->conn->prepare(
      "SELECT id, password, name, role FROM users WHERE username = ?"
    );
    $stmt->bind_param('s', $username);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
      return ['ok' => false, 'msg' => 'User tidak ditemukan'];
    }

    $row = $result->fetch_assoc();

    if (password_verify($password, $row['password'])) {
      $_SESSION['user'] = [
        'id' => $row['id'],
        'name' => $row['name'],
        'role' => $row['role'],
        'username' => $username
      ];
      return [
        'ok' => true,
        'user_id' => $row['id'],
        'username' => $username,
        'name' => $row['name'],
        'role' => $row['role']
      ];
    }

    return ['ok' => false, 'msg' => 'Password salah'];
  }
}
?>