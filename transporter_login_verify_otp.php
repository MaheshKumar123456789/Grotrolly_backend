<?php
header("Content-Type: application/json");
include 'db_connect.php';

// 1. Read JSON input
$json = file_get_contents("php://input");
$data = json_decode($json, true);

// 2. Trim and Clean data
$email = trim($data['email'] ?? '');
$otp   = trim($data['otp'] ?? '');

if (empty($email) || empty($otp)) {
    echo json_encode(["status" => "error", "message" => "Email and OTP required"]);
    exit;
}

// 3. ✅ DEBUG: Check if we find the row first
$sql = "SELECT id, business_name, owner_name, phone FROM transporters WHERE email='$email' AND otp='$otp' AND verified=1";
$check = $conn->query($sql);

if ($check && $check->num_rows > 0) {
    $transporter = $check->fetch_assoc();

    // 4. Clear OTP
    $conn->query("UPDATE transporters SET otp=NULL WHERE email='$email'");

    echo json_encode([
        "status" => "success",
        "message" => "Login successful",
        "name" => $transporter['business_name'], // Pass name for dashboard
        "transporter" => [
            "id" => $transporter['id'],
            "business_name" => $transporter['business_name'],
            "owner_name" => $transporter['owner_name'],
            "email" => $email,
            "phone" => $transporter['phone']
        ]
    ]);
} else {
    echo json_encode(["status" => "error", "message" => "Invalid OTP or Email"]);
}
?>