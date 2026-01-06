<?php
header('Content-Type: application/json');
include 'db_connect.php';

// Get POST data from Android
$email    = $_POST['customer_email'] ?? '';
$pickup   = $_POST['pickup'] ?? '';
$drop     = $_POST['drop_location'] ?? '';
$v_type   = $_POST['vehicle_type'] ?? '';
$fare     = $_POST['fare'] ?? '0';
$payment  = $_POST['payment_method'] ?? 'Cash';
$is_goods = $_POST['is_goods'] ?? 0;

if (empty($email)) {
    echo json_encode(["status" => "error", "message" => "User session expired"]);
    exit;
}

$sql = "INSERT INTO rides (customer_email, pickup_location, drop_location, vehicle_type, fare, payment_method, is_goods) 
        VALUES ('$email', '$pickup', '$drop', '$v_type', '$fare', '$payment', '$is_goods')";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["status" => "success", "message" => "Booking saved to history"]);
} else {
    echo json_encode(["status" => "error", "message" => mysqli_error($conn)]);
}
?>