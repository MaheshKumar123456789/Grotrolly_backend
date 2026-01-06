<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'vendor/autoload.php';

header("Content-Type: application/json");

// DB Connection
$conn = new mysqli("localhost", "root", "", "trollygo");

if ($conn->connect_error) {
    echo json_encode(["status" => "error", "message" => "DB connection failed"]);
    exit;
}

// Read Form Data
$name  = $_POST['name']  ?? '';
$email = $_POST['email'] ?? '';

// Validate
if ($name == "" || $email == "") {
    echo json_encode(["status" => "error", "message" => "Name & Email required"]);
    exit;
}

// Generate OTP
$otp = rand(100000, 999999);

// Check if email already exists
$check = $conn->query("SELECT * FROM users WHERE email='$email'");

if ($check->num_rows > 0) {

    // UPDATE existing user
    $conn->query("UPDATE users SET name='$name', otp='$otp', verified=0 WHERE email='$email'");

} else {

    // INSERT new user
    $conn->query("
        INSERT INTO users (name, email, otp, verified)
        VALUES ('$name', '$email', '$otp', 0)
    ");
}

// SEND OTP EMAIL
$mail = new PHPMailer(true);

try {
    $mail->isSMTP();
    $mail->Host       = 'smtp.gmail.com';
    $mail->SMTPAuth   = true;
    $mail->Username   = 'kommumaheshmahesh24@gmail.com';
    $mail->Password   = 'yrrs nwbk dvqt kyka'; // Gmail App Password
    $mail->SMTPSecure = 'tls';
    $mail->Port       = 587;

    $mail->setFrom('kommumaheshmahesh24@gmail.com', 'TrollyGo');
    $mail->addAddress($email);

    $mail->isHTML(true);
    $mail->Subject = "Your OTP Code";
    $mail->Body    = "<h2>Your OTP is <strong>$otp</strong></h2>";

    $mail->send();

    echo json_encode(["status" => "success", "message" => "OTP sent to email"]);

} catch (Exception $e) {
    echo json_encode(["status" => "error", "message" => "Mail error: " . $mail->ErrorInfo]);
}
?>