<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'PHPMailer/PHPMailer.php';
require 'PHPMailer/SMTP.php';
require 'PHPMailer/Exception.php';

header("Content-Type: application/json");
include 'db_connect.php';

// Read JSON
$data = json_decode(file_get_contents("php://input"), true);
$email = $data['email'] ?? '';

if (empty($email)) {
    echo json_encode(["status"=>"error","message"=>"Email required"]);
    exit;
}

// Check driver exists & verified
$check = mysqli_query(
    $conn,
    "SELECT id FROM drivers WHERE email='$email' AND verified=1"
);

if (mysqli_num_rows($check) !== 1) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Driver not registered or not verified"
    ]);
    exit;
}

// Generate OTP
$otp = rand(100000, 999999);

// Save OTP
mysqli_query(
    $conn,
    "UPDATE drivers SET otp='$otp' WHERE email='$email'"
);

// Send Mail
$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host = 'smtp.gmail.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'kommumaheshmahesh24@gmail.com';
    $mail->Password = 'jgvvasquqplrgdqu'; // NO SPACES
    $mail->SMTPSecure = 'tls';
    $mail->Port = 587;

    $mail->setFrom('kommumaheshmahesh24@gmail.com', 'GoTrolley');
    $mail->addAddress($email);
    $mail->isHTML(true);
    $mail->Subject = "Driver Login OTP";
    $mail->Body = "<h2>Your Login OTP is <b>$otp</b></h2>";

    $mail->send();

    echo json_encode([
        "status"=>"success",
        "message"=>"Login OTP sent to email"
    ]);

} catch (Exception $e) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Mail error: ".$mail->ErrorInfo
    ]);
}
?>
