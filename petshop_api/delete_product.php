<?php
include 'config.php';

// Periksa apakah 'item_name' tersedia di $_POST sebelum digunakan
if (isset($_POST['item_name'])) {
  $item_name = $_POST['item_name'];

  // Hindari SQL Injection dengan menggunakan prepared statements
  $stmt = $conn->prepare("DELETE FROM products WHERE item_name=?");
  $stmt->bind_param("s", $item_name);

  if ($stmt->execute()) {
    echo json_encode(["status" => "success"]);
  } else {
    echo json_encode(["status" => "error", "message" => $stmt->error]);
  }
} else {
  // Jika 'item_name' tidak tersedia di $_POST
  echo json_encode(["status" => "error", "message" => "Item name is not provided"]);
}

$conn->close();
?>
