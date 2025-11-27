<?php
/**
 * Transaction Class
 * Handles checkout transactions with atomic operations
 * 
 * @suppress PhanUndeclaredVariable
 */
class Transaction {
  private $conn;

  public function __construct($db) {
    $this->conn = $db;
  }

  /**
   * Checkout items and create transaction
   */
  public function checkout($user_id, $items) {
    $this->conn->begin_transaction();

    try {
      // Calculate total and validate stock
      $total = 0;
      foreach ($items as $item) {
        $product_id = (int)$item['product_id'];
        $quantity = (int)$item['qty'];

        $stmt = $this->conn->prepare(
          "SELECT price, stock FROM products WHERE id = ? FOR UPDATE"
        );
        $stmt->bind_param('i', $product_id);
        $stmt->execute();
        $row = $stmt->get_result()->fetch_assoc();

        if (!$row) {
          throw new Exception('Produk tidak ditemukan');
        }

        if ($row['stock'] < $quantity) {
          throw new Exception('Stok tidak cukup');
        }

        $total += $row['price'] * $quantity;
      }

      // Create transaction record
      $insert = $this->conn->prepare(
        "INSERT INTO transactions (user_id, total) VALUES (?, ?)"
      );
      $insert->bind_param('id', $user_id, $total);
      $insert->execute();
      $transaction_id = $insert->insert_id;

      // Insert transaction items and update product stock
      foreach ($items as $item) {
        $product_id = (int)$item['product_id'];
        $quantity = (int)$item['qty'];

        $stmt = $this->conn->prepare("SELECT price FROM products WHERE id = ?");
        $stmt->bind_param('i', $product_id);
        $stmt->execute();
        $price = $stmt->get_result()->fetch_assoc()['price'];

        // Update stock
        $update = $this->conn->prepare(
          "UPDATE products SET stock = stock - ? WHERE id = ?"
        );
        $update->bind_param('ii', $quantity, $product_id);
        $update->execute();

        // Insert transaction item
        $insert_item = $this->conn->prepare(
          "INSERT INTO transaction_items (transaction_id, product_id, qty, price) VALUES (?, ?, ?, ?)"
        );
        $insert_item->bind_param('iiid', $transaction_id, $product_id, $quantity, $price);
        $insert_item->execute();
      }

      $this->conn->commit();
      return ['ok' => true, 'transaction_id' => $transaction_id];

    } catch (Exception $e) {
      $this->conn->rollback();
      return ['ok' => false, 'msg' => $e->getMessage()];
    }
  }
}
?>