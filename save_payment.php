<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_POST['email'] ?? '';
$ride_id = $_POST['ride_id'] ?? null;
$amount = $_POST['amount'] ?? '';
$payment_id = $_POST['payment_id'] ?? '';
$method = $_POST['method'] ?? '';
$service_type = $_POST['service_type'] ?? '';

if (empty($email) || empty($amount)) {
    echo json_encode(["status" => "error", "message" => "Required data missing"]);
    exit;
}

$sql = "INSERT INTO payments (ride_id, customer_email, amount, payment_id, method, service_type) 
        VALUES ('$ride_id', '$email', '$amount', '$payment_id', '$method', '$service_type')";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["status" => "success", "message" => "Payment recorded"]);
} else {
    echo json_encode(["status" => "error", "message" => mysqli_error($conn)]);
}
?>