<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;require 'PHPMailer/PHPMailer.php';
require 'PHPMailer/SMTP.php';
require 'PHPMailer/Exception.php';

header("Content-Type: application/json");
include 'db_connect.php';

$json = file_get_contents("php://input");
$data = json_decode($json, true);
$email = trim($data['email'] ?? '');

if (empty($email)) {
    echo json_encode(["status"=>"error","message"=>"Email required"]);
    exit;
}

// 1. Check if transporter exists and is verified
$check = $conn->query("SELECT id FROM transporters WHERE email='$email' AND verified=1");

if ($check->num_rows !== 1) {
    echo json_encode(["status"=>"error","message"=>"Transporter not found or not verified"]);
    exit;
}

// 2. Generate and Save OTP to TRANSPORTERS table
$otp = rand(100000, 999999);
$conn->query("UPDATE transporters SET otp='$otp' WHERE email='$email'");

// 3. Send Email
$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host       = 'smtp.gmail.com';
    $mail->SMTPAuth   = true;
    $mail->Username   = 'kommumaheshmahesh24@gmail.com';
    $mail->Password   = 'jgvvasquqplrgdqu'; 
    $mail->SMTPSecure = 'tls';
    $mail->Port       = 587;

    $mail->setFrom('kommumaheshmahesh24@gmail.com', 'GoTrolley Transporter');
    $mail->addAddress($email);
    $mail->isHTML(true);
    $mail->Subject = "Transporter Login OTP";
    $mail->Body    = "<h2>Your Login OTP is <b>$otp</b></h2>";

    $mail->send();
    echo json_encode(["status"=>"success","message"=>"Login OTP sent to email"]);
} catch (Exception $e) {
    echo json_encode(["status"=>"error","message"=>"Mail error: ".$mail->ErrorInfo]);
}
?>