<?php
include 'config.php';

// Memeriksa apakah data diterima dengan benar
if (isset($_POST['item_name'], $_POST['description'], $_POST['quantity'], $_POST['price'])) {
    $item_name = $_POST['item_name'];
    $description = $_POST['description'];
    $quantity = $_POST['quantity'];
    $price = $_POST['price'];

    // Memastikan data yang dikirim adalah aman dari serangan SQL Injection
    $item_name = mysqli_real_escape_string($conn, $item_name);
    $description = mysqli_real_escape_string($conn, $description);
    // Konversi quantity dan price ke tipe data yang sesuai
    $quantity = intval($quantity);
    $price = floatval($price);

    // Mengubah nama tabel menjadi products
    $sql = "INSERT INTO products (item_name, description, quantity, price) VALUES ('$item_name', '$description', $quantity, $price)";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["status" => "success"]);
    } else {
        echo json_encode(["status" => "error", "message" => $conn->error]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Data tidak lengkap"]);
}

$conn->close();
?>
