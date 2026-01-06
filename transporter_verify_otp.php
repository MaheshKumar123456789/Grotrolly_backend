<?php
header("Content-Type: application/json");
include 'db_connect.php';

$email = $_POST['email'] ?? '';
$otp = $_POST['otp'] ?? '';

// ✅ Check against the 'transporters' table
$check = $conn->query("SELECT * FROM transporters WHERE email='$email' AND otp='$otp'");

if ($check->num_rows == 1) {
    $conn->query("UPDATE transporters SET verified = 1 WHERE email='$email'");
    echo json_encode(["status" => "success", "message" => "Transporter verified successfully!"]);
} else {
    echo json_encode(["status" => "error", "message" => "Invalid OTP"]);
}
?>