<?php
header("Content-Type: application/json");

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

/* MANUAL PHPMailer LOAD (NO COMPOSER) */
require 'PHPMailer/PHPMailer.php';
require 'PHPMailer/SMTP.php';
require 'PHPMailer/Exception.php';

/* DB CONNECTION */
$conn = new mysqli("localhost", "root", "", "trollygo");
if ($conn->connect_error) {
    die(json_encode(["status"=>"error","message"=>"DB Failed"]));
}

/* READ JSON INPUT */
$data = json_decode(file_get_contents("php://input"), true);
$email = $data['email'] ?? '';

if (empty($email)) {
    echo json_encode(["status"=>"error","message"=>"Email required"]);
    exit;
}

/* CHECK USER EXISTS */
$check = $conn->query("SELECT id FROM users WHERE email='$email'");
if ($check->num_rows == 0) {
    echo json_encode(["status"=>"error","message"=>"Email not registered"]);
    exit;
}

/* GENERATE OTP */
$otp = rand(100000, 999999);

/* SAVE OTP */
$conn->query("UPDATE users SET otp='$otp' WHERE email='$email'");

/* SEND MAIL */
$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host       = "smtp.gmail.com";
    $mail->SMTPAuth   = true;
    $mail->Username   = "kommumaheshmahesh24@gmail.com";
    $mail->Password   = "jgvvasquqplrgdqu"; // NO SPACES
    $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
    $mail->Port       = 587;

    $mail->setFrom("kommumaheshmahesh24@gmail.com", "GoTrolley");
    $mail->addAddress($email);

    $mail->isHTML(true);
    $mail->Subject = "Your Login OTP";
    $mail->Body    = "<h2>Your login OTP is <b>$otp</b></h2>";

    $mail->send();

    echo json_encode(["status"=>"success", "message"=>"OTP sent to email"]);

} catch (Exception $e) {
    echo json_encode(["status"=>"error", "message"=>"Mail failed: ".$mail->ErrorInfo]);
}
?>
