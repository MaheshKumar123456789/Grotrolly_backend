<?php
header("Content-Type: application/json");
include 'db_connect.php';

$data = json_decode(file_get_contents("php://input"), true);
$email = $data['email'] ?? '';
$otp = $data['otp'] ?? '';

$check = $conn->query("SELECT * FROM transporters WHERE email='$email' AND otp='$otp'");

if ($check->num_rows == 1) {
    $conn->query("UPDATE transporters SET verified = 1 WHERE email='$email'");
    echo json_encode(["status" => "success", "message" => "Transporter verified successfully!"]);
} else {
    echo json_encode(["status" => "error", "message" => "Invalid OTP"]);
}
?>