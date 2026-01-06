<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_POST['email'] ?? '';
$token = $_POST['fcm_token'] ?? '';
$type  = $_POST['user_type'] ?? 'driver'; // 'driver' or 'transporter'

if (empty($email) || empty($token)) {
    echo json_encode(["status" => "error", "message" => "Missing data"]);
    exit;
}

$table = ($type == 'transporter') ? 'transporters' : 'drivers';
$sql = "UPDATE $table SET fcm_token = '$token' WHERE email = '$email'";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["status" => "success", "message" => "Token updated"]);
} else {
    echo json_encode(["status" => "error", "message" => mysqli_error($conn)]);
}
?>