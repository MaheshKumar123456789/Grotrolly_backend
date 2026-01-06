<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost", "root", "", "trollygo");

if ($conn->connect_error) {
    echo json_encode(["status" => "error", "message" => "DB connection failed"]);
    exit;
}

$email = $_POST['email'] ?? '';
$otp   = $_POST['otp'] ?? '';

if ($email == "" || $otp == "") {
    echo json_encode(["status" => "error", "message" => "Email and OTP required"]);
    exit;
}

// ✅ FETCH NAME FROM DATABASE
$check = $conn->query("SELECT name FROM users WHERE email='$email' AND otp='$otp'");

if ($check->num_rows == 1) {
    $user = $check->fetch_assoc();
    $name = $user['name']; // Get the registered name

    $conn->query("UPDATE users SET verified = 1 WHERE email='$email'");

    echo json_encode([
        "status" => "success",
        "message" => "OTP verified successfully!",
        "name" => $name // ✅ SEND NAME TO APP
    ]);
} else {
    echo json_encode(["status" => "error", "message" => "Invalid OTP or email"]);
}
?>