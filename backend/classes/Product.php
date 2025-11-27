<?php
/**
 * Product Class
 * Handles CRUD operations for products
 * 
 * @suppress PhanUndeclaredVariable
 */
class Product {
  private $conn;

  /**
   * Constructor
   * @param mysqli $db Database connection
   */
  public function __construct($db) {
    $this->conn = $db;
  }

  /**
   * Get all products with category information
   * @return array Array of products
   */
  public function all() {
    // phpcs:disable
    $result = $this->conn->query(
      "SELECT p.*, c.name AS category 
       FROM products p 
       JOIN categories c ON p.category_id = c.id"
    );
    $products = [];
    while ($row = $result->fetch_assoc()) {
      $products[] = $row;
    }
    return $products;
  }

  public function add($category_id, $code, $name, $price, $stock, $description) {
    $stmt = $this->conn->prepare(
      "INSERT INTO products (category_id, code, name, price, stock, description) 
       VALUES (?, ?, ?, ?, ?, ?)"
    );
    $stmt->bind_param('issdis', $category_id, $code, $name, $price, $stock, $description);
    return $stmt->execute();
  }

  public function delete($id) {
    $stmt = $this->conn->prepare("DELETE FROM products WHERE id = ?");
    $stmt->bind_param('i', $id);
    return $stmt->execute();
  }

  public function edit($id, $category_id, $code, $name, $price, $stock, $description) {
    $stmt = $this->conn->prepare(
      "UPDATE products SET category_id = ?, code = ?, name = ?, price = ?, stock = ?, description = ? WHERE id = ?"
    );
    $stmt->bind_param('issdisi', $category_id, $code, $name, $price, $stock, $description, $id);
    return $stmt->execute();
  }

  public function updateStock($id, $qty) {
    $stmt = $this->conn->prepare("UPDATE products SET stock = stock - ? WHERE id = ?");
    $stmt->bind_param('ii', $qty, $id);
    return $stmt->execute();
  }
}
?>