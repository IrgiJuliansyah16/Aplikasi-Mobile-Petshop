<?php
include 'config.php';

// Memeriksa apakah data diterima dengan benar
if (isset($_POST['id'], $_POST['item_name'], $_POST['description'], $_POST['quantity'], $_POST['price'])) {
    $id = $_POST['id'];
    $item_name = $_POST['item_name'];
    $description = $_POST['description'];
    $quantity = $_POST['quantity'];
    $price = $_POST['price'];

    // Memastikan data yang dikirim adalah aman dari serangan SQL Injection
    $id = mysqli_real_escape_string($conn, $id);
    $item_name = mysqli_real_escape_string($conn, $item_name);
    $description = mysqli_real_escape_string($conn, $description);
    // Konversi quantity dan price ke tipe data yang sesuai
    $quantity = intval($quantity);
    $price = floatval($price);

    $sql = "UPDATE products SET item_name='$item_name', description='$description', quantity=$quantity, price=$price WHERE id='$id'";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["status" => "success"]);
    } else {
        echo json_encode(["status" => "error", "message" => $conn->error]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "ID, item_name, description, quantity, and price are required"]);
}

$conn->close();
?>
